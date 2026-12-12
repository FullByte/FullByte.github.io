---
date: 2024-04-30
modified: 2024-04-30
description: Connect Four strategy for the Bier gewinnt team game.
tags:
- Making
- Games
---

# Details

Connect Four uses a seven-column, six-row vertical grid. Players alternate dropping a disc into a column, where it occupies the lowest free position. Four of your own discs in a horizontal, vertical or diagonal line win. The same principles apply to the cans in [Bier gewinnt](index.md).

- **Use the centre:** the middle column participates in more possible four-piece lines than the outer columns.
- **Check immediate wins:** take a winning move when available; otherwise block the opponent's immediate winning move.
- **Create a double threat:** set up two different winning squares that are both playable next turn. The opponent can normally block only one.
- **Track supported squares:** gravity applies to every placement, not just vertical connections. An empty square higher up a column is not playable until the squares below it are filled.
- **Watch diagonals:** check lines in both diagonal directions after each move.
- **Consider what your move supports:** an opponent's disc can support a future placement, but it never counts toward your own four-piece line. Likewise, your move can make an opponent's winning square playable.

See the [build photos](build.md) for the can-sized board.
