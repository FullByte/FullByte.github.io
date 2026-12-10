---
date: 2025-07-02
modified: 2026-12-10
description: PostgreSQL query features, extensions, concurrency, indexing and offline installation on RHEL.
tags:
- Tech
- Scripting
---

# PostgreSQL

PostgreSQL has useful features beyond basic SQL. These notes cover extensions, querying, storage and an offline installation recipe. Query examples assume that the named tables and columns already exist.

## Extensibility: Build Your Own Tools

### Custom Types, Functions and Operators

Define an enum:

```sql
CREATE TYPE mood AS ENUM ('sad', 'ok', 'happy');
```

Functions can use SQL, PL/pgSQL or C. Python and Perl require their procedural-language extensions. Custom operators such as `#` or `<->` must follow PostgreSQL's [operator naming rules](https://www.postgresql.org/docs/current/sql-createoperator.html); not every symbol or combination is legal.

### Extensions

`CREATE EXTENSION` enables an extension in the current database after its supporting files have been installed on the server:

```sql
CREATE EXTENSION pg_trgm;
```

- `pg_trgm`: trigram-based similarity searches and indexed `LIKE`/`ILIKE` searches.
- `hstore`: text key/value pairs.
- `postgis`: GIS types, spatial queries and indexes; installed separately.

### Custom Aggregates

`CREATE AGGREGATE` combines a state-transition function with optional final processing. Built-in examples include `array_agg()` and `string_agg()`.

## Querying

### Full-Text Search

`tsvector` stores normalized searchable terms; `tsquery` represents a search expression. Use the same text-search configuration in the index and query:

```sql
CREATE INDEX articles_content_fts_idx
ON articles USING GIN (to_tsvector('english', coalesce(content, '')));

SELECT *
FROM articles
WHERE to_tsvector('english', coalesce(content, ''))
      @@ to_tsquery('english', 'python & database');
```

This matches articles containing both normalized terms. PostgreSQL also supports dictionaries, ranking and GiST indexes for full-text search.

### JSONB

`jsonb` stores parsed JSON. `->` extracts a JSON value; `->>` extracts text:

```sql
CREATE INDEX users_city_idx ON users ((data->'address'->>'city'));

SELECT *
FROM users
WHERE data->'address'->>'city' = 'New York';
```

This equality query can use the B-tree expression index above. GIN indexes support other JSONB operations, including containment (`@>`); they do not automatically accelerate every extraction expression.

### Window Functions and Analytics

Window functions compute rankings or aggregates without collapsing the input rows:

```sql
SELECT
  user_id,
  score,
  RANK() OVER (ORDER BY score DESC) AS ranking,
  SUM(score) OVER (
    ORDER BY score, user_id
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
  ) AS running_total
FROM leaderboard
ORDER BY score, user_id;
```

`RANK()` gives equal scores the same rank and leaves gaps afterward. The running total uses ascending scores, with a unique `user_id` breaking ties. An explicit `ROWS` frame accumulates one row at a time; the default frame can include all peers with the same ordering value.

### CTEs and Recursive Queries

Common Table Expressions (`WITH` queries) name intermediate results. A recursive CTE can follow parent/child relationships:

```sql
WITH RECURSIVE family_tree AS (
  SELECT id, name, parent_id FROM people WHERE name = 'Alice'
  UNION ALL
  SELECT p.id, p.name, p.parent_id
  FROM people p
  JOIN family_tree f ON p.parent_id = f.id
)
CYCLE id SET is_cycle USING path
SELECT id, name, parent_id
FROM family_tree
WHERE NOT is_cycle;
```

`CYCLE` (PostgreSQL 14+) detects repeated IDs on a path and stops that branch. Filtering `is_cycle` removes the cycle-closing row. If several people are named Alice, this query starts from all of them; select by ID to choose one root.

### Foreign Data Wrappers

Foreign Data Wrappers expose external data as foreign tables. `postgres_fdw` connects to other PostgreSQL databases; `file_fdw` reads server-side files. MySQL and HTTP sources require suitable third-party wrappers.

Example for a remote PostgreSQL database; replace the connection values and ensure that the remote `public` schema contains `users`:

```sql
CREATE EXTENSION postgres_fdw;
CREATE SERVER foreign_db
FOREIGN DATA WRAPPER postgres_fdw
OPTIONS (host 'remote.example.com', dbname 'app', port '5432');

CREATE USER MAPPING FOR CURRENT_USER
SERVER foreign_db
OPTIONS (user 'remote_reader', password 'ReplaceWithPassword');

CREATE SCHEMA remote;
IMPORT FOREIGN SCHEMA public
FROM SERVER foreign_db INTO remote;

SELECT * FROM remote.users LIMIT 5;
```

The mapped remote account needs access to the imported tables. Queries can join local and foreign tables, but network transfer and which operations are executed remotely affect performance.

### Lateral Joins: Top N Per Group

`LATERAL` lets you use columns from the left table in a subquery on the right.

```sql
SELECT u.id AS user_id, p.id AS post_id, p.created_at
FROM users AS u
LEFT JOIN LATERAL (
  SELECT id, created_at
  FROM posts
  WHERE posts.user_id = u.id
  ORDER BY created_at DESC NULLS LAST, id DESC
  LIMIT 3
) AS p ON true
ORDER BY u.id, p.created_at DESC NULLS LAST, p.id DESC;
```

This returns up to three posts per user, including users without posts. A unique post ID breaks timestamp ties. `NULLS LAST` keeps posts with unknown timestamps out of the newest positions.

### Upsert with `ON CONFLICT`

Insert or update in a single statement. The conflict target must be backed by a matching unique constraint or index:

```sql
INSERT INTO users(id, name)
VALUES (1, 'Alice')
ON CONFLICT (id)
DO UPDATE SET name = EXCLUDED.name;
```

`EXCLUDED` contains the proposed row. `DO NOTHING` is an alternative when existing rows should remain unchanged.

## Transactions and Notifications

### Multi-Version Concurrency Control (MVCC)

- Ordinary reads use snapshots rather than locking rows against writes. Explicit row locks and schema changes can still cause blocking.
- At the default READ COMMITTED isolation level, each statement gets a new snapshot. REPEATABLE READ uses a stable transaction snapshot after its first non-transaction-control statement.
- `VACUUM`, usually run by autovacuum, reclaims dead row versions once no active snapshot needs them. Regular vacuum generally makes space reusable inside the table, rather than returning it to the filesystem.

### Transactional DDL

Many schema changes can be rolled back:

```sql
BEGIN;
ALTER TABLE users ADD COLUMN mood mood;
ROLLBACK;
```

The added column is removed by `ROLLBACK`; this example uses the enum defined earlier. Not every operation is transactional: `CREATE DATABASE` and `VACUUM`, for example, cannot run inside a transaction block.

### LISTEN/NOTIFY

In the receiving session:

```sql
LISTEN mychannel;
```

In another session connected to the same database:

```sql
NOTIFY mychannel, 'payload info';
```

Notifications are delivered after the sending transaction commits. A receiving session inside a transaction processes them after that transaction ends. Only currently listening sessions receive notifications; there is no stored history for disconnected clients.

## Storage and Indexing

### Table Inheritance

```sql
CREATE TABLE vehicle (id serial, name text);
CREATE TABLE car (num_wheels int) INHERITS (vehicle);
```

Queries on `vehicle` include child-table rows by default; `SELECT * FROM ONLY vehicle` excludes them. Primary keys, unique constraints, foreign keys and indexes are not inherited, so a parent key does not enforce uniqueness across the hierarchy.

### Constraint Exclusion and Partitioning

Declarative partitioning divides a table by RANGE, LIST or HASH. Partition pruning can skip partitions that cannot match a query's partition-key conditions, at planning or execution time.

Constraint exclusion is a separate, planning-time mechanism based on `CHECK` constraints, often used with inheritance-based partitioning. Neither mechanism removes the need for useful indexes within the remaining partitions.

### Index Types

Beyond B-tree, try:

* **GIN**: great for arrays, JSONB, full-text
* **GiST**: for geometric/range data
* **BRIN**: compact summaries for large tables whose indexed values correlate with physical row order, often timestamps in append-oriented data
* **SP-GiST**, **hash**, and more

The operator and query must match the index's operator class. An index type alone does not guarantee a faster query.

### Temporal Data and History

Range types such as `tsrange` and `tstzrange` store periods; `int4range` stores integer intervals, not timestamps. Exclusion constraints can prevent overlapping periods.

Range types do not automatically retain previous row values. "As of" queries require history tables, application logic, triggers or a suitable temporal extension.

## Access Control and Query Analysis

### Row-Level Security (RLS)

Enable RLS with `ALTER TABLE ... ENABLE ROW LEVEL SECURITY`, then define policies with `CREATE POLICY`. Policies filter visible rows through `USING` and validate inserted or updated rows through `WITH CHECK`, in addition to normal table permissions.

With RLS enabled and no applicable policy, access is denied by default. Table owners normally bypass policies unless `FORCE ROW LEVEL SECURITY` is enabled; superusers and roles with `BYPASSRLS` still bypass them.

### Query Tools

- `EXPLAIN` shows the estimated plan without running the query.
- `EXPLAIN (ANALYZE, BUFFERS)` executes the statement and reports actual timings, row counts and buffer usage. For INSERT, UPDATE or DELETE, that includes the data changes.
- `pg_stat_statements` aggregates statistics for normalized queries. Add it to `shared_preload_libraries`, restart the server, then run `CREATE EXTENSION pg_stat_statements` in the database used to inspect its view.

See the [PostgreSQL documentation](https://www.postgresql.org/docs/current/) for feature details and version-specific behavior.

## Offline Installation of PostgreSQL 14 on RHEL 9.5

Historical reference for PGDG packages on RHEL 9.5 x86_64. PostgreSQL 14 reached end of community support on November 12, 2026; it is deprecated for new installations. See the [versioning policy](https://www.postgresql.org/support/versioning/) for supported releases, including PostgreSQL 19.

Prepare packages on an online system with the same architecture, RHEL minor release and repository content as the offline target. PGDG's current repositories track recent RHEL minor releases; their newest RPMs are not guaranteed to work on an older pinned 9.5 system. Use matching repository snapshots and packages for this historical recipe. For a current installation, obtain the matching setup instructions from [PGDG's Red Hat download page](https://www.postgresql.org/download/linux/redhat/) and update the major-version package names, paths and service name together.

### Preparation on the Online System

First, run these commands on a system with internet access.

#### Add the PostgreSQL Repository

On a matching RHEL 9 x86_64 system, the PGDG repository package is installed with:

```bash
sudo dnf install -y https://download.postgresql.org/pub/repos/yum/reporpms/EL-9-x86_64/pgdg-redhat-repo-latest.noarch.rpm
```

#### Disable the Default PostgreSQL Module

Disable the distribution's PostgreSQL module when using PGDG packages, rather than mixing the two packaging families:

```bash
sudo dnf -qy module disable postgresql
```

#### Install the DNF Download Plugin

This plugin will let you download packages (and dependencies) without installing them:

```bash
sudo dnf install -y dnf-plugins-core
```

#### Download PostgreSQL 14 and All Dependencies

Use a dedicated directory so unrelated RPMs are not included. `--alldeps` includes dependencies already installed on the online machine; `--resolve` alone skips them:

```bash
mkdir -p pg14_rpms
cd pg14_rpms
dnf download --resolve --alldeps postgresql14 postgresql14-server
```

The downloaded RPMs are placed in the current directory. Download any additional extensions, such as `postgresql14-contrib`, with the same dependency options if needed.

#### Package All RPM Files into an Archive

To make transferring files to the offline server easier, compress them into a single archive:

```bash
tar czvf pg14_rpms.tar.gz *.rpm
```

### Installation on the Offline Server (RHEL 9.5)

Perform the following steps on the offline target.

#### Transfer and Extract the Archive

Copy `pg14_rpms.tar.gz` to your offline server (via USB stick, SCP, etc.).

Extract the archive in your preferred directory (e.g., `/tmp/pg14_rpms`):

```bash
mkdir -p /tmp/pg14_rpms
cp pg14_rpms.tar.gz /tmp/pg14_rpms/
cd /tmp/pg14_rpms
tar xzvf pg14_rpms.tar.gz
```

#### Install the RPM Packages

Now install all the RPMs:

```bash
sudo dnf --disablerepo='*' install ./*.rpm
```

Disabling repositories prevents DNF from fetching metadata or packages over the network. Missing dependencies require adding the matching RPMs to the bundle. GPG verification errors instead require importing the signing keys for the package sources; disabling signature checks does not resolve dependencies.

#### Initialize and Start PostgreSQL

For a new, uninitialized PGDG PostgreSQL 14 cluster, initialize the data directory:

```bash
sudo /usr/pgsql-14/bin/postgresql-14-setup initdb
```

Enable and start the PostgreSQL service:

```bash
sudo systemctl enable --now postgresql-14
```

`enable --now` both starts the service and enables it at boot. Check the running server:

```bash
sudo systemctl status postgresql-14 --no-pager
sudo -u postgres /usr/pgsql-14/bin/psql -c 'SELECT version();'
```

The unversioned `postgresql-setup` and `postgresql.service` belong to RHEL's distribution packages, not this PGDG installation.
