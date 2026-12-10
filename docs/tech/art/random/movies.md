---
date: 2023-12-22
modified: 2023-12-22
description: Create movie-style terminal visuals by displaying random bytes with hexyl.
tags:
- Tech
- Art
---

# Movies

Technical information on screens in movies is often made-up data chosen for its appearance.

Here is a way to create similar visuals with no deeper meaning:

## Hex Viewer

Use [hexyl](https://github.com/sharkdp/hexyl), a colorized hex viewer, to display random bytes. It shows hexadecimal values alongside a character representation; it does not edit the input.

Install on Debian or Ubuntu:

```sh
sudo apt install hexyl
```

Run this in Bash on Linux. Each frame reads 512 fresh bytes from `/dev/urandom`; the loop stops after 1,000 frames, or earlier with Ctrl+C:

```bash
for ((n = 0; n < 1000; n++)); do
    clear
    hexyl --color always -n 512 /dev/urandom || break
    sleep 0.1
done
```
