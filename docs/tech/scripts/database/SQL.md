---
date: 2023-12-22
modified: 2026-12-10
description: SQL Server login administration, join examples, conditional expressions and built-in functions.
tags:
- Tech
- Scripting
---

# Microsoft SQL Server

```txt
   _..------.._
.-~            ~-.
|                |
|"-..________..-"|
|                |  ____   ___  _
|                | / ___| / _ \| |
|"-..________..-"| \___ \| | | | |
|                |  ___) | |_| | |___
|                | |____/ \__\_|_____|
|"-..________..-"|
|                |
|                |
 "-..________..-"
```

## Administration

### Create a Login and Database User

Create a SQL Server login, map it to a user in an existing database, then add that user to `db_owner`. The login authenticates at server level; the user and role membership belong to the selected database. `db_owner` grants full database administration.

```SQL
USE master;
GO
CREATE LOGIN [YourLoginName] WITH PASSWORD = 'ReplaceWithYourPassword!42';
GO
USE YourDatabaseName;
GO
CREATE USER [YourLoginName] FOR LOGIN [YourLoginName];
ALTER ROLE [db_owner] ADD MEMBER [YourLoginName];
```

`GO` separates batches in tools such as SSMS and `sqlcmd`; it is not a T-SQL statement. A SQL-authenticated login requires SQL Server's mixed authentication mode. `ALTER ROLE ... ADD MEMBER` replaces the deprecated `sp_addrolemember` procedure.

## Queries

### JOIN

Assume table1 has the following columns and data:

- id (unique identifier)
- name (name of an individual)

| id | name    |
|----|---------|
| 1  | Alice   |
| 2  | Bob     |
| 3  | Charlie |
| 4  | Diana   |

And table2 has the following columns and data:

- id (unique identifier)
- table1_id (nullable foreign key referencing id in table1)
- hobby (hobby of the individual)

| id | table1_id | hobby    |
|----|-----------|----------|
| 1  | 1         | Reading  |
| 2  | 2         | Swimming |
| 3  | 3         | Painting |
| 4  | 3         | Dancing  |
| 5  | NULL      | Gardening |

Diana has no hobby row, and Gardening is not assigned to anyone. These unmatched rows make the outer joins differ from the inner join.

![db-joins](_db-joins.webp)

#### INNER JOIN

This join returns rows when there is a match in both tables.

```SQL
SELECT table1.id, table1.name, table2.hobby
FROM dbo.table1
INNER JOIN dbo.table2 ON table1.id = table2.table1_id;
```

#### LEFT JOIN (or LEFT OUTER JOIN)

This join returns all rows from the left table, and the matched rows from the right table. If there is no match, NULLs are returned for columns of the right table.

```SQL
SELECT table1.id, table1.name, table2.hobby
FROM dbo.table1
LEFT JOIN dbo.table2 ON table1.id = table2.table1_id;
```

#### RIGHT JOIN (or RIGHT OUTER JOIN)

This join returns all rows from the right table, and the matched rows from the left table. If there is no match, NULLs are returned for columns of the left table.

```SQL
SELECT table1.id, table1.name, table2.hobby
FROM dbo.table1
RIGHT JOIN dbo.table2 ON table1.id = table2.table1_id;
```

#### FULL OUTER JOIN

This join returns every matching pair plus unmatched rows from either table. Columns from the missing side are `NULL`; matching pairs are not duplicated.

```SQL
SELECT table1.id, table1.name, table2.hobby
FROM dbo.table1
FULL OUTER JOIN dbo.table2 ON table1.id = table2.table1_id;
```

#### CROSS JOIN

This join returns the Cartesian product of the two tables, meaning every combination of rows from the two tables.

```SQL
SELECT table1.id, table1.name, table2.hobby
FROM dbo.table1
CROSS JOIN dbo.table2;
```

For this sample, the joins return 4 rows for INNER, 5 for LEFT, 5 for RIGHT, 6 for FULL OUTER and 20 for CROSS. Charlie appears twice in matching joins because he has two hobbies. Use `ORDER BY` when a particular result order is needed.

### CASE

Assuming `table1` also has a `statusID` column, this example translates it into a text label:

```SQL
SELECT
CASE t.statusID
    WHEN 0 THEN 'Created'
    WHEN 200 THEN 'Running'
    WHEN 300 THEN 'HALTED'
    WHEN 400 THEN 'Canceled'
    WHEN 500 THEN 'Finished'
    ELSE '-undefined-'
END AS StatusText
FROM dbo.table1 AS t;
```

### COALESCE

```SQL
SELECT COALESCE(NULL, NULL, 'fallback') AS FirstNonNullValue;
```

`COALESCE` returns the first non-`NULL` expression, or `NULL` if every argument is `NULL`. Empty strings are not `NULL`; argument types must be compatible.

### UPSERT

UPSERT inserts a row when its key is absent and updates a conflicting row when the key already exists. The key normally has a primary-key or unique constraint. Syntax and concurrency behavior depend on the database.

- Conflict Detection: The database determines whether the proposed row conflicts with an existing key.
- Update or Insert:
  - If the record exists: The operation updates the existing record. Typically, this involves modifying one or more fields with new values.
  - If the record does not exist: The operation inserts a new record into the table with the given values.

The specific behavior and implementation of an UPSERT operation can vary between different SQL database systems, but the core concept remains the same. Here are some databases and when they introduced UPSERT, if at all:

- PostgreSQL: `INSERT ... ON CONFLICT`, introduced in PostgreSQL 9.5 (January 2016).
- MySQL: `INSERT ... ON DUPLICATE KEY UPDATE`.
- SQLite: SQLite supports UPSERT as of version 3.24.0, released in June 2018.
- SQL Server: `MERGE` was introduced in SQL Server 2008. A transactional UPDATE/INSERT pattern is another option; neither is equivalent to an unprotected application-side existence check.
- Oracle: Oracle Database uses the MERGE statement, like SQL Server, to perform UPSERT operations.

## XML, Identity Columns and System Functions

### Return XML from a Query

```SQL
SELECT id, name
FROM dbo.table1
FOR XML AUTO, TYPE, XMLSCHEMA, ELEMENTS XSINIL;
```

`FOR XML` is appended to a `SELECT`. `TYPE` returns an XML value, `XMLSCHEMA` includes an inline XSD schema, and `ELEMENTS XSINIL` represents `NULL` columns as elements marked `xsi:nil`.

### Insert Explicit Identity Values

For imports or migrations, `IDENTITY_INSERT` allows explicit values in an identity column. Only one table per session can have this setting enabled:

This example assumes `dbo.Example` exists with an identity column `id` and a column `name`:

```SQL
SET IDENTITY_INSERT dbo.Example ON;
INSERT INTO dbo.Example (id, name) VALUES (42, 'Imported row');
SET IDENTITY_INSERT dbo.Example OFF;
```

An inserted identity value above the current counter advances the counter; inserting a smaller value does not reset it.

### Built-in Functions

```SQL
SELECT HOST_NAME() AS ClientHostName;
SELECT GETUTCDATE() AS CurrentUtcTime;
SELECT SUSER_SNAME() AS CurrentLoginName;
```

`HOST_NAME()` is supplied by the client, not the SQL Server machine's hostname. `GETUTCDATE()` returns the server's current UTC time without a timezone offset. `SUSER_SNAME()` returns the current login name, not a "superuser"; `USER_NAME()` returns the current database user.
