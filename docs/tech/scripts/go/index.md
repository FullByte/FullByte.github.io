---
date: 2023-12-22
modified: 2026-12-10
description: Initialize a Go module, synchronize dependencies and run a program.
tags:
- Tech
- Scripting
---

# Go

## Dependencies

From the project root, create a module if there is no `go.mod` file:

``` sh
go mod init project
```

`project` is a local example module path. For published code, use the repository's import path, such as `github.com/yourname/project`.

Synchronize dependencies with the packages imported by your source code and tests:

``` sh
go mod tidy
```

`tidy` adds missing module requirements, removes unused ones and downloads required modules. Keep `go.mod` and, when generated, `go.sum` with the source code.

## Run a Program

For a `main` package in the current directory:

``` sh
go run .
```

`go run main.go` runs the named file only; `go run .` includes the other Go files belonging to the package. See [Managing dependencies](https://go.dev/doc/modules/managing-dependencies).
