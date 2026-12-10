---
date: 2023-12-28
modified: 2026-12-10
description: Python examples for strings, algorithms, HTTP requests, terminal colors, files and small databases.
tags:
- Tech
- Scripting
---

# Python Snippets

![_is_it_worth_the_time.png](_is_it_worth_the_time.webp)

## File Path

Get the script filename, directory and full path:

``` py
from pathlib import Path
import sys

script_path = Path(__file__).resolve()
print("sys.argv[0] =", sys.argv[0])
print("file =", script_path.name)
print("directory =", script_path.parent)
print("full path =", script_path)
```

`sys.argv[0]` is the invocation name and may be relative. `__file__` is available in script files, not ordinary notebook cells. `Path.cwd()` gives the current working directory, which can differ from the script's directory.

## Web

Serve files from the current directory with Python 3:

``` sh
python -m http.server 8008 --bind 127.0.0.1
```

Open `http://127.0.0.1:8008/`. The historical Python 2 equivalent was `python -m SimpleHTTPServer 8008`; Python 2 is deprecated/end-of-life.

## String and List Manipulation

- Decode bytes to text: `b'a string'.decode('ascii')`; use the encoding of the input.
- Convert a string to an integer: `int(string)`.
- Convert an integer to a string: `str(integer)`.
- Remove duplicate hashable values while preserving order: `L = list(dict.fromkeys(L))`. `list(set(L))` does not preserve list order.
- Input space separated integers in a list: ```lis = list(map(int, input().split()))```
- Get Integers from a String (space separated): ```ints = [int(x) for x in S.split()]```
- Swap two numbers a and b: ```a, b = b, a```

## Functions

- Factorial: `from math import factorial; print(factorial(5))`. `factorial` accepts nonnegative integers.
- Get even numbers: ```evenNumbers =[x for x in range(11) if x % 2 == 0]```
- Three-element subsets: `from itertools import combinations; print(list(combinations([1, 2, 3, 4, 5, 6], 3)))`. This returns subsets of size 3, not all possible subset sizes.
- Finding greatest common divisor:

    ``` py
    def gcd(a, b):
        a, b = abs(a), abs(b)
        while b:
            a, b = b, a % b
        return a

    print(gcd(48, 18))
    ```

- Lambda function for squaring a number:

    ``` py
    sqr = lambda x: x * x
    print(sqr(5))
    ```

### Random Strings and Passwords

`secrets.choice` draws from the operating system's randomness source. Extra characters extend the alphabet; their inclusion in any individual result is not guaranteed.

``` py title="randomstring.py"
import secrets
import string

def getpassword(pwlength, extrachars):
    if pwlength <= 0:
        raise ValueError("Password length must be positive")
    alphabet = string.ascii_letters + string.digits + string.punctuation + extrachars
    return "".join(secrets.choice(alphabet) for _ in range(pwlength))

print("English password: " + getpassword(22, ""))
print("German password:  " + getpassword(22, "äöüßÄÖÜẞ"))
print("Italian password: " + getpassword(22, "ÀÈÉÌÒÙàèéìòù"))
print("French password:  " + getpassword(22, "ÀÂÄÆÇÈÉÊËÎÏÔŒÙÛÜàâäæçèéêëîïôœùûü"))
print("Spanish password: " + getpassword(22, "¡¿ÁÉÍÑÓÚÜáéíñóúü"))
```

### Execute Commands

This example runs the Unix `ls` command, captures decoded standard output and leaves standard error visible:

``` py title="execute-shell-command.py"
import subprocess

result = subprocess.run(
    ['ls', '-l', '.'],
    cwd='/',
    check=True,
    text=True,
    stdout=subprocess.PIPE,
)
print(result.stdout, end="")
```

`check=True` raises an exception for a nonzero exit code. Arguments are passed as a list, without invoking a shell.

## Network

### HTTP JSON Request

Use an endpoint that actually returns JSON:

``` py title="HTTP-JSON-request.py"
import json
import urllib.error
import urllib.request

req = urllib.request.Request(
    "https://jsonplaceholder.typicode.com/todos/1",
    headers={"Accept": "application/json"},
)

try:
    with urllib.request.urlopen(req, timeout=10) as response:
        data = json.load(response)
    print(json.dumps(data))
except urllib.error.HTTPError as error:
    with error:
        print(error.code)
        print(error.read())
    raise
```

### HTTP Plain-Text Request

``` py title="HTTP-Plain-request.py"
import urllib.error
import urllib.request

req = urllib.request.Request("https://example.com")

try:
    with urllib.request.urlopen(req, timeout=10) as response:
        encoding = response.headers.get_content_charset() or "utf-8"
        data = response.read().decode(encoding)
    print(data)
except urllib.error.HTTPError as error:
    with error:
        print(error.code)
        print(error.read())
    raise
```

Both examples close the response and set a 10-second socket timeout. HTTP errors print the status and body before being re-raised; connection failures and malformed JSON also propagate as exceptions.

## Colors

Print ANSI terminal colors and reset the formatting afterward:

``` py title="colors.py"
class colors:
    reset = '\033[0m'
    bold = '\033[01m'
    dim = '\033[02m'
    underline = '\033[04m'
    reverse = '\033[07m'
    strikethrough = '\033[09m'
    invisible = '\033[08m'

    class fg:
        black = '\033[30m'
        red = '\033[31m'
        green = '\033[32m'
        yellow = '\033[33m'
        blue = '\033[34m'
        purple = '\033[35m'
        cyan = '\033[36m'
        lightgrey = '\033[37m'
        darkgrey = '\033[90m'
        lightred = '\033[91m'
        lightgreen = '\033[92m'
        lightyellow = '\033[93m'
        lightblue = '\033[94m'
        pink = '\033[95m'
        lightcyan = '\033[96m'

    class bg:
        black = '\033[40m'
        red = '\033[41m'
        green = '\033[42m'
        yellow = '\033[43m'
        blue = '\033[44m'
        purple = '\033[45m'
        cyan = '\033[46m'
        lightgrey = '\033[47m'

print(f"{colors.bold}{colors.fg.green}Success!{colors.reset}")
```

## Argument Parsing

The positional arguments are optional because of `nargs='?'`. Repeating `--optional VALUE` builds a list because of `action='append'`:

``` py
import argparse

parser = argparse.ArgumentParser(description="description")
parser.add_argument("input", help="Input", nargs='?')
parser.add_argument("output", help="Output", nargs='?')
parser.add_argument("--optional", help="optional", action='append')

args = parser.parse_args()

if args.optional is not None:
    print("The optional input was provided.")

print(args.input)
print(args.output)
```

## File Operations

- `x` creates new file, returns error when it exists.
- `a` appends to file, creates it when it does not exist.
- `w` overwrites file, creates it when it does not exist.

Append "Append example" to file.txt:

``` py
with open("file.txt", "a", encoding="utf-8") as output:
    output.write("Append example\n")
```

Skip the first two lines:

``` py
with open("file.txt", encoding="utf-8") as source:
    lines_after_2 = source.readlines()[2:]
```

## Iteration

Range

``` py
for i in range(10):
    print(i)
```

Deduplicate List

``` py
mylist = [3, 1, 3, 2, 1]
newlist = []
for i in mylist:
    if i not in newlist:
        newlist.append(i)
print(newlist)

newlist = list(dict.fromkeys(mylist))
print(newlist)
```

Both produce `[3, 1, 2]`. The loop also handles unhashable values, such as nested lists; the dictionary approach requires hashable values.

## Databases

### TinyDB

Install: `python -m pip install tinydb`.

Example for a new `db.json`. Running the insert calls again adds more records:

``` py
from tinydb import TinyDB, Query

Magazine = Query()
with TinyDB("db.json") as db:
    db.insert({'type': 'OSFY', 'count': 700})
    db.insert({'type': 'EFY', 'count': 800})
    print(db.all())

    db.update({'count': 1000}, Magazine.type == 'OSFY')
    print(db.search(Magazine.type == 'OSFY'))
    print(db.search(Magazine.count > 750))

    db.remove(Magazine.count < 900)
    print(db.all())
    db.truncate()
    print(db.all())
```

`truncate()` clears the current table; it replaces the old `purge()` API. The context manager closes the database storage.

For an in-memory database:

``` py
from tinydb import TinyDB
from tinydb.storages import MemoryStorage

with TinyDB(storage=MemoryStorage) as db:
    db.insert({'type': 'OSFY', 'count': 700})
    print(db.all())
```

### SQLite

`sqlite3` is included with standard CPython installations. This example creates a table with unique logins, inserts a record and reads it back:

``` py
from contextlib import closing
import sqlite3

def sql_insert(conn, data):
    login = data[0]
    with conn:
        cursor = conn.execute(
            "INSERT INTO exampletable (login, email) VALUES (?, ?) "
            "ON CONFLICT(login) DO NOTHING",
            data,
        )
    if cursor.rowcount == 0:
        print(f"User {login} already in database")

def sql_fetch(conn):
    return conn.execute("SELECT * FROM exampletable ORDER BY id").fetchall()

with closing(sqlite3.connect("sqlite.db")) as conn:
    with conn:
        conn.execute(
            "CREATE TABLE IF NOT EXISTS exampletable "
            "(id INTEGER PRIMARY KEY, login TEXT UNIQUE, email TEXT)"
        )
    sql_insert(conn, ('0xfab1', 'mail@example.com'))
    print(sql_fetch(conn))
```

Placeholders pass values separately from SQL, so quotes in logins remain literal data. The unique constraint and `ON CONFLICT` handle duplicate logins at database level. This syntax requires SQLite 3.24+.

`CREATE TABLE IF NOT EXISTS` does not alter an existing table. If an older `exampletable` already exists without the unique constraint, update that schema before using this example. `closing` closes the connection; `with conn` commits or rolls back each transaction.

## Art

Half-pyramid pattern:

``` py
n = 5
print('\n'.join('* ' * i for i in range(1, n + 1)))
```

