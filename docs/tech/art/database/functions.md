---
date: 2024-01-03
modified: 2024-01-03
description: Generate terminal artwork with Redis LOLWUT and select the Schotter-inspired version.
tags:
- Tech
- Art
---

# Functions

There are some databases with built-in functions that help create digital art.

## Redis

### LOLWUT

[`LOLWUT`](https://redis.io/docs/latest/commands/lolwut/) is a Redis command, introduced in Redis 5.0, that is designed to be entertaining and not technologically useful. It returns generative art and the running server's version.

From the code: "This file implements the LOLWUT command. The command should do something fun and interesting, and should be replaced by a new implementation at each new version of Redis."

The default output depends on the Redis version. To select the Redis 5 artwork explicitly, run:

```sh
redis-cli --raw LOLWUT VERSION 5
```

This version is inspired by Georg Nees' *Schotter* (plotter on paper, 1968). An orderly grid of squares becomes increasingly displaced and rotated toward the bottom, illustrating the interplay between order and disorder. Redis renders it using Unicode Braille characters.

The optional numbers control terminal columns, squares per row, and squares per column:

```sh
redis-cli --raw LOLWUT VERSION 5 80 10 15
```

The defaults are `66 8 12`. `VERSION 5` selects the artwork, not the server software version; the footer still reports the actual Redis version.

![_lolwut](_lolwut.webp)

Sources:

- <https://antirez.com/news/123>
- <https://github.com/redis/redis/blob/unstable/src/lolwut.c>
