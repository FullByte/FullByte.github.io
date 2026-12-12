---
date: 2023-12-22
modified: 2023-12-22
description: A dice-driven hex-tile race to connect opposite board edges.
tags:
- Making
- Games
---

# HexaRoll

Players: 2-4. Suggested age: 8+.

Be the first to connect your two target edges with an unbroken chain of your colored markers.

## Equipment and setup

- 49 hexagonal tiles: 33 plain tiles and four each of Arrow, Pause, Reroll and Extra Turn.
- One pawn and 49 claim markers per player, in distinct colors.
- Two six-sided dice and a scoring pad.

Choose player 1 randomly and number the others clockwise. Shuffle the tiles face down into a 7-by-7 rhombus. Two cells are adjacent when they share a side. Number columns and rows 1-7; the six neighbors of `(x, y)` are `(x+1, y)`, `(x-1, y)`, `(x, y+1)`, `(x, y-1)`, `(x+1, y-1)` and `(x-1, y+1)`, when inside the board.

Players 1 and 3 connect columns 1 and 7; players 2 and 4 connect rows 1 and 7. With fewer players, use only the corresponding player numbers. Each player puts their pawn on any tile along their first target edge, without revealing or claiming it.

## Turn

1. Roll both dice and move your pawn between one step and their sum, through adjacent tiles.
2. Pawns may share tiles, cross claimed tiles and revisit a tile during movement.
3. If your destination is unclaimed, reveal it and place one of your markers on it. Both plain and special tiles can be claimed.
4. Check for a winning chain immediately. If all tiles are claimed, end the round; otherwise resolve a newly revealed special tile.

Landing on a claimed tile moves your pawn but does not change ownership. Special effects happen only on the first reveal.

| Tile | Effect |
|---|---|
| Arrow | Move your pawn one cell in the direction printed on the tile, if that cell exists; do not claim it |
| Pause | Skip your next regular turn |
| Reroll | Roll one die and optionally move up to that many steps; do not claim another tile |
| Extra Turn | Take another complete turn immediately |

Mark an Arrow's direction before shuffling, using one of the six neighbor directions above. Pause markers do not stack. A skipped regular turn clears its Pause marker; bonus turns do not clear it. Consecutive Extra Turn tiles can grant further bonus turns.

## Scoring

A chain uses only your markers and side-to-side adjacency, including at least one tile on each target edge. The first completed chain wins the round and scores one point.

If all 49 tiles are claimed without a winner, the largest connected group of one color wins one point; tied players each score one point.

Play three rounds. Rotate the starting player clockwise each round and reset all tiles and markers. Highest total wins; equal totals share the win.