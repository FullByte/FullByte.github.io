---
date: 2023-12-22
modified: 2023-12-22
description: These notes are from a challenge I did @hackthebox called CubeMadness1.
tags:
- Tech
- Security
---

# Cube Madness 1

These notes are from a challenge I did @[hackthebox](https://hackthebox.com) called [CubeMadness1](https://app.hackthebox.com/challenges/cubemadness1).

Download and extract the challenge files, then:

- Start the game "HackTheBox CubeMadness1.exe"
- Run [Cheat Engine](https://cheatengine.org/)
- Use **Select a process to open** and select the running `HackTheBox CubeMadness1.exe` process.

![CubeMadness1](_CubeMadness1-1.webp)

In Cheat Engine, let's find the cube counter:

- Set **Value Type** to **4 Bytes** and start the first scan with **Unknown initial value**.
- Without collecting a cube, run **Next Scan** with **Unchanged value**.
- Collect one cube, then run **Next Scan** with **Increased value by...** set to `1` (or use **Increased value**).
- Repeat these scans until only a few candidates remain. Their values should track the on-screen cube count.

If the current count is known, **Exact Value** is also a useful first scan. Addresses will differ between runs; the addresses in the screenshots are examples, not fixed offsets.

![CubeMadness1](_CubeMadness1-2.webp)

Add a candidate to the address list, then change its value to `20` :)

Change one candidate at a time and check whether the on-screen counter changes. If it does not, try the next candidate rather than assuming every matching value controls the score.

![CubeMadness1](_CubeMadness1-3.webp)

Once the cube counter is changed to `20`, the flag is shown in the middle of the map:

![CubeMadness1](_CubeMadness1-4.webp)
