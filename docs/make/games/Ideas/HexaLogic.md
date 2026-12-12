---
date: 2023-12-22
modified: 2023-12-22
description: A two-player logic-circuit puzzle using four binary inputs and truth-table challenges.
tags:
- Making
- Games
---

# HexaLogic

Players: 2. Suggested age: 10+.

Build a circuit that matches a challenge's output for every combination of four binary inputs.

## Equipment and setup

Each player needs four input tiles labeled A-D, one output tile, three copies of each gate type below, and paper for drawing connections. Gate tiles may be hexagonal; drawn wires, rather than tile contact, define the circuit.

Prepare eight challenge cards using the expressions below. On each card, write the 16 output bits for inputs `0000` through `1111`, with A as the leftmost bit. Keep the expression on the back as an answer key.

1. A AND B
2. A OR B
3. A XOR B
4. NOT A
5. (A AND B) OR C
6. (A OR B) AND (NOT C)
7. A XOR B XOR C XOR D
8. (A AND B) OR (C AND D)

Choose the first starting player randomly and shuffle the cards. Both players work on the same revealed challenge, but build separate circuits. Start each round with no gates placed.

## Gates and wiring

Signals are always 0 or 1. NOT has one input; every other gate has two.

| Inputs | AND | OR | NAND | NOR | XOR | XNOR |
|---|---:|---:|---:|---:|---:|---:|
| 0, 0 | 0 | 0 | 1 | 1 | 0 | 1 |
| 0, 1 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1, 0 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1, 1 | 1 | 1 | 0 | 0 | 0 | 1 |

NOT changes 0 to 1 and 1 to 0.

A wire runs from an input tile or gate output to a gate input or the final output. One signal may feed several destinations, including both inputs of a gate. Crossing wires do not join. Every gate input must have exactly one source, and feedback loops are not allowed.

## Turn

Alternate turns. Choose one action:

1. Place one gate and connect all its inputs.
2. Reconnect the inputs of one placed gate.
3. Remove one gate that does not feed another gate.
4. Submit your circuit.

Use at most six gates at once. After a placement, reconnection or removal, you may freely reconnect the final output to any input or gate output.

To submit, evaluate the final output for all 16 input combinations. Both players check the result against the card. An incorrect submission uses the turn but does not end the round.

## Scoring

The first correct submission scores one point. If both players have taken 12 turns without a correct submission, the round ends without a point.

Play all eight cards, alternating the starting player each round. Highest score wins; equal scores share the win.