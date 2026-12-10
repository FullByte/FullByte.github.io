---
date: 2023-12-22
modified: 2026-12-10
description: Export SQLite query results to an Excel workbook with Python and pandas.
tags:
- Tech
- Scripting
---

# SQLite

## Create an Excel Report

This is a Python script, not a SQL query. It uses Python's `sqlite3` module, pandas and the openpyxl Excel writer:

``` sh
python -m pip install pandas openpyxl
```

Replace `your.db` and `yourtable` with an existing SQLite database and table:

``` python
from contextlib import closing
import sqlite3

import pandas as pd

with closing(sqlite3.connect("file:your.db?mode=ro", uri=True)) as con:
    df = pd.read_sql_query("SELECT * FROM yourtable;", con)

df.to_excel("report.xlsx", index=False, engine="openpyxl")
```

`mode=ro` opens the database read-only and reports a missing file instead of creating an empty database. `closing` closes the connection even if the query fails; a SQLite connection's own context manager handles transactions but does not close it.

The output includes column headers but omits pandas' row index. `to_excel` replaces an existing workbook at the same path and loads the query result into memory before writing it.
