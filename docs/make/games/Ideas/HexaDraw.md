---
date: 2023-12-22
modified: 2023-12-22
description: A hex-board card game about building a connected six-pattern chain.
tags:
- Making
- Games
---

# HexaDraw {#hexdraw}

Players: 2-4. Suggested age: 10+.

Place all six of your pattern cards as one connected chain.

## Equipment and setup

- 36 hexagonal tiles: six copies of each pattern, numbered 1-6.
- One six-card deck per player, containing patterns 1-6 in that player's color.
- One pawn and six colored claim markers per player.
- Two six-sided dice and a scoring pad.

Build a 6-by-6 rhombus, with one copy of each pattern in every row. Shuffle the six tiles within each row, then turn them face down. Adjacent cells share a side; use the six hex-neighbor directions described in [HexaRoll](HexaRoll.md#equipment-and-setup).

Choose the starting player randomly and play clockwise. Shuffle each player's deck and deal two cards to that player. Put the remaining four cards in their draw pile. Each player starts their pawn on any boundary tile, without revealing it.

## Turn

1. Roll both dice and move between one step and their sum through adjacent tiles. Pawns may cross occupied tiles, share cells and revisit cells.
2. Reveal your destination if it is face down.
3. On an unclaimed tile, you may play the matching pattern card from your hand. Your first card can be placed anywhere; every later card must touch your most recently placed card.
4. Place your marker on the tile and keep the played card face up beside the board. Draw one replacement card if your draw pile is not empty.
5. If you do not play a card, draw one card instead, if available. There is no hand limit.

Each tile holds at most one player's marker. Cards stay played for the rest of the round, so each pattern can be used only once by each player.

## Card effects

Resolve the effect only when its card is played, after checking for a win.

| Pattern | Effect |
|---|---|
| 1 | Move one cell toward the next higher column, if inside the board; do not reveal or claim that destination |
| 2 | Choose an opponent to skip their next regular turn; skip markers do not stack |
| 3 | Roll one die and optionally move up to that many steps; do not reveal or claim another tile |
| 4 | Take another complete turn immediately |
| 5 or 6 | No additional effect |

A skipped regular turn clears its skip marker. Bonus turns do not clear it.

## Ending and scoring

Playing your sixth card wins the round immediately and scores one point. The placement rule ensures that all six cards form an uninterrupted path.

Track progress: revealing a tile, drawing a card or playing a card resets the stall counter. If two full circuits of regular turns pass without any progress, end the round. Bonus turns can reset the counter; skipped turns count as regular turns. The player with the most played cards scores one point; tied leaders each score one point.

Play three rounds, rotating the starting player clockwise and resetting the board and decks each round. Highest total wins; ties share the win.