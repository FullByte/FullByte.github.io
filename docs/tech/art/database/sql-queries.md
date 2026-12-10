---
date: 2023-12-22
modified: 2023-12-22
description: Draw Mandelbrot approximations, Christmas trees, and a man with a hat using recursive SQL queries.
tags:
- Tech
- Art
---

# SQL Queries

The following examples are not mine but this is soooo cool :)

These examples use different SQL dialects: PostgreSQL with PostGIS for geometry, SQLite for text Mandelbrot output, Oracle for the trees, and PostgreSQL for the hat. Use a monospaced result viewer that preserves leading spaces for the text drawings.

## Mandelbrot Set

### PostgreSQL with PostGIS

Source: <https://blog.jooq.org/fun-with-postgis-mandelbrot-set-game-of-life-and-more/>

Requires the PostGIS extension in the current PostgreSQL database. View the returned geometry in a spatial result viewer, such as DBeaver's. The query plots points that escape within the iteration limit; reversing the final comparison gives the complementary finite approximation.

``` sql
WITH RECURSIVE

  -- These are the dimensions that you can play around with
  dims (r1, r2, i1, i2, s, it, p) AS (
    VALUES (
      
      -- The dimensions of the real axis
      -2::float, 1::float, 
      
      -- The dimensions of the imaginary axis
      -1.5::float, 1.5::float, 
      
      -- The step size on each axis, per pixel or sprite
      0.01::float, 
      
      -- The maximum number of iterations
      100, 
      
      -- Squared escape-radius threshold
      256.0::float
    )
  ),
  
  -- The square again, as before
  sprites (s) AS (VALUES
    (st_polygonfromtext('polygon ((0 0, 0 1, 1 1, 1 0, 0 0))'))
  ),
  
  -- The number plane, as ints
  n1 (r, i) AS (
    SELECT r, i 
    FROM
      dims, 
      generate_series((r1 / s)::int, (r2 / s)::int) r,
      generate_series((i1 / s)::int, (i2 / s)::int) i
  ),
  
  -- The number plane as scaled floats
  n2 (r, i) AS (
    SELECT r::float * s::float, i::float * s::float
    FROM dims, n1
  ),
  
  -- The recursive calculation of the Mandelbrot formula
  -- zn = (zn-1)^2 + c
  l (cr, ci, zr, zi, g, it, p) AS (
    SELECT r, i, 0::float, 0::float, 0, it, p FROM n2, dims
    UNION ALL
    SELECT cr, ci, zr*zr - zi*zi + cr, 2*zr*zi + ci, g + 1, it, p 
    FROM l
    
    -- The recursions stops when we reach the maximum
    WHERE g < it
    
    -- Continue on the boundary; escape requires a value greater than p
    AND zr*zr + zi*zi <= p
  ),
  
  -- Find the last calculated value per point in the
  -- complex number plane c (cr, ci), discard the others
  x (cr, ci, zr, zi, g) AS (
    SELECT DISTINCT ON (cr, ci) cr, ci, zr, zi, g
    FROM l
    ORDER BY cr, ci, g DESC
  )
  
-- Turn every calculated point into a square
SELECT
  st_union(
    st_translate(sprites.s, round(cr / dims.s), round(ci / dims.s))
  )
FROM x, sprites, dims

-- Retain points that escaped within the iteration limit
-- Use <= p for the complementary finite approximation
WHERE zr*zr + zi*zi > p;
```

Example output:

![mandelbrot](_mandelbrot.webp)

To zoom in, replace only the `dims` CTE in the full query:

```sql
dims (r1, r2, i1, i2, s, it, p) AS (VALUES (
  (-0.925-0.032)::float, (-0.925+0.032)::float,
  (0.266-0.032)::float, (0.266+0.032)::float,
  0.00005::float, 100, 256.0::float
))
```

`s` controls the sampling step, `it` the iteration limit, and `p` the squared escape radius. Keep `p` at least `4`; reducing `s` increases the number of sampled points. The fine zoom above samples `1,640,961` points; use a larger step for a smaller preview.

### SQLite text output

An alternative based on SQLite's [recursive query example](https://www.sqlite.org/lang_with.html#outlandish_recursive_query_examples). Integer grid indices keep the axis endpoints stable, and ordered inputs keep the characters and output rows in drawing order.

``` sql
WITH RECURSIVE
  xaxis(n, x) AS (
    VALUES(0, -2.0)
    UNION ALL
    SELECT n+1, -2.0+(n+1)*0.05 FROM xaxis WHERE n<64
  ),
  yaxis(n, y) AS (
    VALUES(0, -1.0)
    UNION ALL
    SELECT n+1, -1.0+(n+1)*0.1 FROM yaxis WHERE n<20
  ),
  m(iter, cx, cy, x, y) AS (
    SELECT 0, x, y, 0.0, 0.0 FROM xaxis, yaxis
    UNION ALL
    SELECT iter+1, cx, cy, x*x-y*y + cx, 2.0*x*y + cy FROM m 
     WHERE (x*x + y*y) <= 4.0 AND iter<28
  ),
  m2(iter, cx, cy) AS (
    SELECT max(iter), cx, cy FROM m GROUP BY cx, cy
  ),
  a(cy, t) AS (
    SELECT cy, group_concat(substr(' .+*#', 1+min(iter/7,4), 1), '')
    FROM (SELECT iter, cx, cy FROM m2 ORDER BY cy, cx)
    GROUP BY cy
  )
SELECT group_concat(rtrim(t), char(10)) AS Mandelbrot
FROM (SELECT t FROM a ORDER BY cy);
```

Example output:

![mandelbrot](_mandelbrot2.webp)

## Christmas Tree

ASCII art Christmas trees using an **Oracle** recursive CTE (`WITH`, without PostgreSQL's `RECURSIVE` keyword).

- Source: <https://learnsql.com/blog/draw-christmas-tree-sql/>

Code

```sql
WITH small_tree(tree_depth,pine) AS (
  SELECT 1 tree_depth,
  rpad(' ',10,' ') || '*'
  || rpad(' ',20,' ') || '*'
  || rpad(' ',20,' ') || '*'
  pine
  FROM   dual
  UNION ALL
  SELECT small_tree.tree_depth +1 tree_depth,
  rpad(' ',10-small_tree.tree_depth,' ') || rpad('*',small_tree.tree_depth+1,'.') || lpad('*',small_tree.tree_depth,'.')
  || rpad(' ',20-2*small_tree.tree_depth,' ') || rpad('*',small_tree.tree_depth+1,'.') || lpad('*',small_tree.tree_depth,'.')
  || rpad(' ',20-2*small_tree.tree_depth,' ') || rpad('*',small_tree.tree_depth+1,'.') || lpad('*',small_tree.tree_depth,'.') pine
  FROM   small_tree
  where small_tree.tree_depth < 10
)
SELECT pine
FROM small_tree
ORDER BY tree_depth;
```

Result

``` txt
          *                    *                    *
         *.*                  *.*                  *.*
        *...*                *...*                *...*
       *.....*              *.....*              *.....*
      *.......*            *.......*            *.......*
     *.........*          *.........*          *.........*
    *...........*        *...........*        *...........*
   *.............*      *.............*      *.............*
  *...............*    *...............*    *...............*
 *.................*  *.................*  *.................*
```

## Man with a Hat

Draw a man with a hat using a **PostgreSQL** recursive CTE. The final ordering keeps the hat above the face; `CHR(92)` supplies a literal backslash independently of string-escape settings.

- Source: <https://learnsql.com/blog/draw-sql-recursive-queries/>

Code

```sql
WITH RECURSIVE hat
AS (
  SELECT
    CAST(REPEAT(' ', 11) || '/V' || CHR(92) AS VARCHAR(100))
      AS hat_pattern,
    1 AS level
  
  UNION ALL
      
  SELECT
    CAST(
      REPEAT(' ', 10-level) || '/'
        || REPEAT('V', 2 * level + 1) || 'V' || CHR(92)
        AS VARCHAR(100))
      AS repeated_pattern,
    hat.level + 1
  FROM hat
  WHERE level < 6
),
drawing(position, line) AS (
SELECT level, hat_pattern
FROM hat
  
UNION ALL
  
SELECT 7,
  CAST(
    REPEAT(' ', 5) || '|' || '             ' || '|'
    AS VARCHAR(100))
  AS forehead
  
UNION ALL
  
SELECT 8,
  CAST(
    REPEAT(' ', 5) || '|' || '  O   /   O  ' || '|'
    AS VARCHAR(100))
  AS eyes
  
UNION ALL
  
SELECT 9,
  CAST(
    REPEAT(' ', 5) || '|' || '     /_      ' || '|'
    AS VARCHAR(100))
  AS nose
  
UNION ALL
SELECT 10,
  CAST(
    REPEAT(' ', 5) || '|' || '     ~~~~~   ' || '|'
    AS VARCHAR(100))
  AS mouth
  
UNION ALL
SELECT 11,
  CAST(
    REPEAT(' ', 5) || '|' || '   {  |  }   ' || '|'
    AS VARCHAR(100))
  AS chin
)
SELECT line
FROM drawing
ORDER BY position;
```

![sql-hat-guy](_sql-hat-guy.webp)
