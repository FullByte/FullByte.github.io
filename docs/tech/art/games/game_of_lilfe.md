---
date: 2025-01-16
modified: 2025-01-16
description: Generate Game of Life videos with FFmpeg, custom colors, and downloadable starting patterns.
tags:
- Tech
- Art
---

# Game of Life

## FFmpeg

FFmpeg's [life source filter](https://ffmpeg.org/ffmpeg-filters.html#life) simulates a two-dimensional cellular automaton. Each source pixel is one cell, and each frame is one generation.

Conway's Game of Life uses `B3/S23`: a dead cell is born with exactly three live neighbors, and a live cell survives with two or three. Custom rules such as `S34/B23` produce a different automaton.

### Options

These names belong inside the filter expression. Aliases such as `f`, `r`, and `s` are not the command-line options `-f`, `-r`, and `-s`.

| Option | Meaning |
| --- | --- |
| `filename` / `f` | Initial grid file; without a file, the grid is generated randomly. |
| `size` / `s` | Simulation dimensions in cells. Defaults to the file's dimensions, or `320x240` for a random grid. A smaller file pattern is centered in a larger specified grid. |
| `rate` / `r` | Frame rate, default `25`. This also controls generations per second. |
| `rule` | Birth/survival rule, default `B3/S23`; an integer rule encoding is also supported. |
| `random_fill_ratio` / `ratio`, `random_seed` / `seed` | Initial population density and random seed; used only when no grid file is supplied. A fixed seed makes the starting grid reproducible. |
| `stitch` | Wrap opposite grid edges, enabled by default. Set `stitch=0` for dead cells beyond the boundary. |
| `life_color`, `death_color`, `mold_color`, `mold` | Cell colors and fading trails left by dead cells. Higher `mold` values fade faster; `mold=0` disables the trail effect. |

### Random grid

Generate ten seconds at 30 fps. Nearest-neighbor scaling enlarges each cell to a sharp 4x4 pixel square:

```sh
ffmpeg -f lavfi -i "life=s=160x120:r=30:ratio=0.3:seed=123,scale=640:480:flags=neighbor" -c:v libx264 -pix_fmt yuv420p -frames:v 300 _ffmpeg_game_of_life1.mp4
```

### Colors and trails

Generate thirty seconds at 60 fps, with green live cells, red newly dead cells, and trails fading toward the default black `mold_color`:

```sh
ffmpeg -f lavfi -i "life=s=160x90:mold=10:r=60:ratio=0.1:seed=123:death_color=0xC83232:life_color=0x00ff00,scale=960:540:flags=neighbor" -c:v libx264 -crf 41 -pix_fmt yuv420p -frames:v 1800 _ffmpeg_game_of_life2.mp4
```

### Grid files

Use spaces for dead cells and `O` (or another visible ASCII character) for live cells. A period is a live cell, not an empty one. Keep LF line endings and a newline after the last row: FFmpeg's file reader counts newline-terminated rows.

Download a pattern below and run this command from the directory containing the file. The 64x48 simulation gives the glider room to move; `stitch=0` prevents it from wrapping around the edges:

```sh
ffmpeg -f lavfi -i "life=filename=_ffmpeg_gol_grid_glider.grid:s=64x48:r=30:rule=B3/S23:stitch=0:life_color=0xff0000:death_color=0x000000:mold_color=0x777777:mold=1,scale=640:480:flags=neighbor" -c:v libx264 -pix_fmt yuv420p -frames:v 300 _ffmpeg_game_of_life3.mp4
```

### Starting patterns

#### Glider

[Grid](_ffmpeg_gol_grid_glider.grid): moves diagonally by one cell every four generations.

```txt
 O
  O
OOO
```

#### Small Exploder

[Grid](_ffmpeg_gol_grid_exploder.grid): a seven-cell seed that expands before settling.

```txt
 O
OOO
O O
 O
```

#### Oscillator (blinker)

[Grid](_ffmpeg_gol_grid_oscillator.grid): alternates between horizontal and vertical lines with period two.

```txt
OOO
```

#### Random-looking seed

[Grid](_ffmpeg_gol_grid_random.grid): a fixed sample, rather than a newly randomized grid.

```txt
O OO O
 O O
  OO O
```

#### Square Block

[Grid](_ffmpeg_gol_grid_square.grid): a still life that remains unchanged under `B3/S23`.

```txt
OO
OO
```

#### X pattern

[Grid](_ffmpeg_gol_grid_x.grid): uses `X` rather than `O` to mark live cells.

```txt
XX  XX
  XX
 XX XX
```

### Video

<iframe width="560" height="315" src="https://www.youtube.com/embed/_iM5B3cQudU" title="FFmpeg Game of Life examples" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>
