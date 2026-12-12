---
date: 2023-12-22
modified: 2025-07-28
description: Ghidra setup and radare2 static-analysis commands, with version-specific debugging lab notes.
tags:
- Tech
- Tools
---

# Reverse Engineering

Analyze copies of files in an isolated environment. Static analysis does not require executing the sample; debugging, emulation, plugins, and imported scripts have different risks. Do not debug an untrusted executable on a shared host.

## Ghidra

- Ghidra source: <https://github.com/NationalSecurityAgency/ghidra>
- Ghidra page: <https://ghidra-sre.org>

Download the official **release distribution**, not GitHub's source-code ZIP, and extract it into its own directory. Follow that release's Java requirements: current upstream instructions require a **64-bit JDK 25**, while older Ghidra releases used older JDKs. Launch `ghidraRun` on Unix or `ghidraRun.bat` on Windows. Java requirements for building Ghidra from source are a separate concern.

Ghidra Scripts/Plugins/Extension:

- <https://github.com/AllsafeCyberSecurity/awesome-ghidra>
- <https://github.com/AllsafeCyberSecurity/ghidra_scripts>

## Radare2

| What          | Where                                            |
|---------------|--------------------------------------------------|
| Official Page | <https://www.radare.org>                         |
| Source        | <https://github.com/radareorg/radare2>           |
| Download      | <https://github.com/radareorg/radare2/releases/> |
| Install       | sys/install.sh                                   |

`sys/install.sh` is the Unix source-install script, not a Windows installer. Prefer a verified release package for your platform; check the checksum and avoid blindly executing a remote installer.

### Cheat Sheet

Open normally for static inspection: `r2 /path/to/file`. This parses executable metadata without requesting the deeper `-A` analysis. `r2 -n /path/to/file` instead **skips binary metadata loading** and opens a bare file view, normally at offset 0; it is not just a faster equivalent of normal loading.

- basic function analysis: `aa`; deeper automated analysis: `aaa` (or launch with `r2 -A FILE`)
- show sections: `iS`
- list functions: `afl`
- list imports: `ii`
- list entrypoints: `ie`
- seek to function: `s sym.main`
- open project: `P <name>` (`Po` was the older spelling)
- save project: `Ps <name>`
- edit project notes: `Pn -`

#### inspecting a function

- show basic block disassembly: `pdb`
- show function disassembly: `pdf`
- analyze function arguments at a call: `afa`
- show function signature: `afs`
- show function variables/arguments: `afv`
- rename function variable: `afvn new_name old_name`
- display/change function variable type: `afvt name [type]`
- add/analyze function: `af`

#### visual mode

These are keys **inside visual mode**, not host shell commands. Press `?` in the current view for the installed version's bindings.

- enter visual mode: `V`
- select function, variable, xref: `v`
- open the flags/comments/functions HUD: `_`, then type a filter
- user-friendly HUD: `??`
- older configurations used `$R2HOME/hud` for custom lists; locations/settings are version-dependent
- show cursor: `c`
- definition submenu: `d`; rename the current function with `:afn new_name`
- add comment: `;`
- remove comment: `;-`

#### graph mode

`VV` opens the **visual graph interface**, normally for the current function. It is a visual submode, distinct from the standard hexdump/disassembly view; a function needs valid basic-block analysis to display usefully. Press `?` inside the graph for current bindings.

- enter graph modes: `VV`
- historical graph rendering-mode shortcuts (not different kinds of analysis graphs):
- forward: `p`
- backwards: `P`

- types of graphs:
- graph view
- graph view + opcode bytes
- esil
- esil + comments
- overview

- seek/jump within the graph: `g`, then select the destination as prompted
- undo seek: `u`
- define new function at cursor: `df`
- rename current function via a command: `:afn new_name`
- show comments: `'`
- add comment: `/`
- add comment (complex): `:CC!`
- select a basic block using navigation/Tab (the original `???` was an unfinished placeholder)
- seek to next bb: `tab`
- seek to previous bb: `Shift+Tab`
- if bb has conditional branch:
- seek to True target: `t`
- seek to False target: `f`

#### pipe,grep,etc

- exec multiple cmd: `;`
- pipeline cmd: `|`
- run host shell command: `!command`; `!!command` captures output into radare2's console
- grep:
- `<cmd>~<string>` grep string from command output
- `<cmd>~[n]` grep also the 'n' column
- `<cmd>~:n` grep also the 'n' row

### analysis, assembly, memory

- analyze functions: `af`
- interpret data words at the stack pointer in a live debug context: `ad @ rsp` or `ad @ esp` (not full stack/function analysis)
- search for opcode: `/a`
- search for rop/jop/etc: `/R`
- search for bytes: `/x `
- translate current virtual seek address to physical/file offset where a mapping exists: `?p` (use `s` to display the current seek address)

### Example usage

Historical Linux/x86-64 lab transcripts. The first `r2 ...` line is a host-terminal command; subsequent lines are entered at the radare2 prompt. `-d` **executes/debugs** the program. Addresses, register names, variable offsets and symbols are build/session-specific; ASLR means a copied breakpoint may not refer to the intended instruction.

#### tryhackme adventofcyber2

Example from doing this tryhackme challenge <https://tryhackme.com/room/adventofcyber2> → "[Day 17] Reverse Engineering ReverseELFneering"

```text
r2 -d ./challenge1

b+1024
e anal.bb.maxsize=2048
aa

afl~main
pdf @main
db 0x00400b62
px @rbp-0xc
ds
dr
px @rbp-0x8
```

#### Tryhackme introtox8664 and rfirmware

Just some notes from the tryhackme tutorials [intro to x86-64](https://tryhackme.com/room/introtox8664) and [Dumping Router Firmware](https://tryhackme.com/room/rfirmware)

Open the trusted lab program `if2` for debugging/analysis:

```text
r2 -d if2
e asm.syntax=att
aaa
afl
```

Output:

![_radare2_part1](_radare2_part1.webp)

Set breakpoint at popq %rbp

```text
pdf @main
db 0x561d78dd863c
```

Output:

![_radare2_part2](_radare2_part2.webp)

Start execution of the program:

```text
dc
px @ rbp-0x8
px @ rbp-0x4
px @ rbp-0xc
```

Output:

![_radare2_part3](_radare2_part3.webp)

Read value of var_ch, var_8h, var_4h before popq/retq as requested.

Task 5 open loop2

```text
r2 -d loop2
e asm.syntax=att
aaa
afl
pdf @main

db 0x55ffc9760620 # sarl
dc
dc
```

Read at second loop

```text
px @ rbp-0x8
px @ rbp-0xc
```

Read at end of loop

```text
dc
px @ rbp-0x8
px @ rbp-0xc
```

task6 - crackme1

```text
r2 -d crackme1
e asm.syntax=att
aaa
afl
pdf @main

px @ rbp-0x48
px @ rbp-0x54
```

The last two expressions inspect the historical `var_48h` and `var_54h` locations respectively; the old parenthesized annotations were not executable radare2 address syntax.
