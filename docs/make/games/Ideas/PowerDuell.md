---
date: 2023-12-22
modified: 2023-12-22
description: A two-player electronic-component card duel with energy points, storage and attacks.
tags:
- Making
- Games
---

# PowerDuell

Players: 2.

Use electronic-component cards to gain energy points, protect them in storage and attack your opponent's life-point total.

## Equipment and setup

Each player has an identical 20-card deck: four Resistors, four Capacitors, four Transistors, four AND Gates and four OR Gates. Each also needs counters for active energy, stored energy, life points and turns.

Shuffle separately and draw three cards each. Both players start with three life points, zero active energy and zero stored energy. Choose the first player randomly.

Active energy is limited to 100 points; storage is limited to 40. Excess gained energy is lost. Energy points are game values, separate from the electrical reference ratings.

## Turn

1. Draw one card. If your draw pile is empty, shuffle your discard pile to form a new one.
2. Either play one card and resolve its effect, or release up to 20 stored points into active energy, subject to the active limit.
3. If you have at least 50 active points, you may spend 50 to make one attack. Your opponent loses one life point. At most one attack is allowed per turn.
4. Discard down to five cards if necessary, then pass the turn.

Played cards go to your discard pile. A zero-effect play or a zero-point release is allowed.

| Card | Game effect |
|---|---|
| Resistor | Gain 10 active points |
| Transistor | Gain 20 active points |
| Capacitor | Move up to 20 active points into storage, subject to the storage limit |
| AND Gate | Gain 10 active points if you have at least 10 stored points; otherwise gain none |
| OR Gate | Choose either to gain 10 active points or to steal up to 10 of your opponent's active points |

Stored points cannot be stolen. A steal is limited by the opponent's available active points and your remaining active capacity. Stored points must be released before they can pay for an attack.

## Ending the game

Reducing your opponent to zero life points wins immediately.

Otherwise, after both players have taken 20 turns, the player with more life points wins. If life points are equal, compare active plus stored energy; equal totals are a draw.

## Electrical reference values

The ratings printed on the cards use amperes (A), volts (V) and watts (W). For these example values, power is `P = V × I`.

| Card | Current | Voltage | Power |
|---|---:|---:|---:|
| Resistor | 1 A | 5 V | 5 W |
| Capacitor | 0.5 A | 10 V | 5 W |
| Transistor | 2 A | 10 V | 20 W |
| AND Gate | 0.1 A | 2 V | 0.2 W |
| OR Gate | 0.1 A | 2 V | 0.2 W |

Electrical charge is measured in coulombs, not volts. For a constant current, `Q = I × t`; a capacitor's stored charge is `Q = C × V`. These formulas do not determine the game's point values.
