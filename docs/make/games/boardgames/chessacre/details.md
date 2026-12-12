---
date: 2023-12-22
modified: 2023-12-22
description: Chessacre coordinates and examples of Explode, Convert and Protect.
tags:
- Making
- Games
---

# Examples

## Notation

Chessacre uses coordinates adapted from [algebraic notation for chess](https://en.wikipedia.org/wiki/Algebraic_notation_(chess)): files a-h and main-board ranks 1-8. This identifies squares without defining full notation for Chessacre's extra actions and abilities.

The additional recruitment ranks are 0 and 9, as illustrated below:

![algebraic-notation](_algebraic-notation.drawio.svg)

## Explode

Explode hits the eight squares immediately surrounding the attacker, including diagonals and any recruitment squares within range. The attacker survives. Unprotected figures, friendly or enemy, are killed; protected figures lose Protect instead. The Explode ring is consumed and returned to the supply.

![Explode_Killzone](_example_explode1.drawio.svg)

The player with the explosion ability can use the explosion optionally after moving. In this case all figures are hit within the radius. In this example 3 figures would be killed (black pawn, black knight, white pawn). The attacking player doesn't receive a protection ability for this attack but receives 2x2 credits (2 credits for each enemy kill) once the turn is over.

![Explode_Killzone](_example_explode2.drawio.svg)

Although figures can not attack the recruitment area, an explosion will kill all figures in range including the recruitment area. In this example the white queen kills the recruited black bishop as well as the two black pawns within range. The attacking queen doesn't receive a protection ability for this attack but the player receives 3x2 credits (2 credits for each enemy kill) once the turn is over.

## Convert

Choose an unprotected enemy on one of the eight surrounding squares and move the attacker's Convert ring onto it. If the target has not escaped the range by the end of its next turn, remove it and replace it with a recruitable figure of the same type and opposite colour. If none is available, remove it without replacement. Return the ring to the supply after a successful conversion; an escaping target may keep it as a Convert ability.

A king targeted by Convert is in check and may use the dice-free king move described in the [rules](index.md#move). Converting the king ends the game.

![example_convert](_example_convert1.drawio.svg)

![example_convert](_example_convert2.drawio.svg)

## Protect

An ordinary capture grants Protect if a marker is available. Protect absorbs one attack, then returns to the supply; the attacker stays on its starting square. There are five Protect markers in total, with one placed on each king during setup. Explode and Convert do not grant Protect.

![example_protect](_example_protect1.drawio.svg)

![example_protect](_example_protect2.drawio.svg)

See the [full rules](index.md) for dice results, recruitment costs and credit rewards.
