---
date: 2023-12-22
modified: 2023-12-22
description: A two-player maze duel with shared switches, logic gates and secret output patterns.
tags:
- Making
- Games
---

# LogicGate Duell

Players: 2. Suggested age: 12+.

Move through a maze to change shared switches and gates. Reach the central output display with your secret three-bit pattern.

## Equipment and setup

- A 5-by-5 board, two pawns and four binary switch markers.
- Three gate spaces, each with a selector for AND, OR, NOT, NAND, NOR, XOR or XNOR.
- Eight goal cards, labeled with the patterns `000` through `111`.
- A scoring pad.

Use this fixed layout. Dots, switches and gate spaces are walkable; `#` spaces are walls.

```text
A  .  G1 .  B
.  #  .  #  .
.  .  G3 .  .
.  #  .  #  .
C  .  G2 .  D
```

Choose player 1 randomly; they begin the first round. Player 1 starts at the leftmost cell of the middle row; player 2 starts at the rightmost cell.

Set all switches A-D to 0. Start G1 as AND, G2 as OR and G3 as XOR. The fixed connections are:

- G1 takes A and B.
- G2 takes C and D.
- G3 takes the outputs of G1 and G2.

The display at G3 shows three bits in the order **G1, G2, G3**. Gate definitions are the [HexaLogic truth table](HexaLogic.md#gates-and-wiring); NOT uses only the first listed input.

Remove the goal card matching the initial display, shuffle the other seven and deal one secret goal to each player.

## Turn

1. Move zero, one or two orthogonal steps, avoiding walls. Pawns may pass through or share cells.
2. At your destination, optionally perform one action: flip that switch between 0 and 1, or replace that gate's type with any of the seven types.
3. Recalculate G1, G2 and G3 in order.
4. If you are at G3, have personally flipped at least one switch during this round, and the display matches your goal, reveal the card and win the round.

Changing a shared gate or switch changes the display for both players. Arriving at a switch does not flip it automatically. Each player records their own first switch flip.

## Scoring

A round win scores one point. After each player has taken 12 turns without a win, the round ends without a point.

Play three rounds. Reset switches, gates, pawns and goal cards each round, alternating the starting player. Highest score wins; ties share the win.