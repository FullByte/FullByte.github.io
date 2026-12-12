---
date: 2023-12-22
modified: 2023-12-22
description: Analyze Windows native binary size with SizeBench using matching PE and PDB files.
tags:
- Tech
- Tools
---

# Size Bench

SizeBench is a utility that analyzes PDB information to help you optimize and reduce the size of your binaries (DLLs, EXEs, and other PE files). You can break down a binary by sections of the PE file, COFF Groups, static libraries, OBJ file, even by source file - to see which parts of your code and data contribute meaningfully to on-disk and in-memory size. SizeBench can also run heuristic analyses to help you find likely sources of waste, including inefficient usage of virtual functions, duplicated data, and C++ templated code that is "almost foldable" to look for quick opportunities to reduce size.

| What          | Where                                                                                  |
|---------------|----------------------------------------------------------------------------------------|
| Official Page | <https://www.microsoft.com/en-us/p/sizebench/9ndf4n1wg7d6#activetab=pivot:overviewtab> |
| Source        | <https://github.com/microsoft/SizeBench> |
| Documentation | <https://github.com/microsoft/SizeBench/tree/main/EndUserDocs> |

Use the final **native PE binary and its matching PDB** from the same build, ideally a representative Release/shipping build. It is not enough to provide an unrelated PDB with the same filename.

Install from the Microsoft Store and choose **Examine a Binary**, or **Start a diff** with both before/after binary-PDB pairs. If its command-line launcher is available:

```cmd
sizebench.exe ".\build\mybinary.exe" ".\build\mybinary.pdb"
sizebench.exe ".\baseline\mybinary.exe" ".\baseline\mybinary.pdb" ".\build\mybinary.exe" ".\build\mybinary.pdb"
```

SizeBench's documented analysis targets code linked with Microsoft's native `link.exe`; `lld-link` PDBs and ordinary managed .NET binaries are not supported. "Size in Memory" describes the binary's mapped layout, not a measurement of a running process's total RAM/working set. Compare disk and memory columns separately, and investigate heuristic findings before changing code.

PDBs and exported reports can reveal symbol names and source paths; do not publish private build artifacts unintentionally.

## Links

- Blog Post: <https://devblogs.microsoft.com/performance-diagnostics/sizebench-a-new-tool-for-analyzing-windows-binary-size/>
