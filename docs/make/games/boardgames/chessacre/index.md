---
date: 2023-12-22
modified: 2025-07-28
description: Chessacre combines chess movement, dice, recruitable pieces and special abilities.
tags:
- Making
- Games
---

# Rules

Chessacre is a chess variant in which figures may gain abilities and new figures can be recruited for credits.
Credits are earned during the game for various actions. Each turn a player has 3 actions to recruit or move figures.
Roll three dice for each move action to determine which figures can be moved, select one and move this figure according to regular chess movement rules.
Spend credits to recruit new figures and place them at the end of the board in the recruitment zone.
On their first move, recruited figures must enter their spawn quarter.
Killing an enemy enables the protect ability.
The explosion and convert abilities are picked up on the marked places on the board.
Killing or converting the enemy king ends the game.

See the [notation and ability examples](details.md).

## Chess board

This chess variant requires eight columns and ten ranks: an 8x8 main board plus a recruitment rank at each end. It has special zones and fields as follows:

![board-overview](_board-overview.drawio.svg)

There are 4 states a figure can be in: active, recruited, recruitable or killed:

- **Active figures** can move freely across the board according to standard chess rules and their abilities.
- Figures in the **recruitment area** must enter the board within their spawn quarter on their first move.
- **Recruitable figures** can be recruited as an action if you have enough credits.
- **Killed figures** can be resurrected as an action. Otherwise these figures can no longer be used.

All figures start as recruitable figures. Separate killed figures and recruitable figures during the game as follows:

![chessacre-overview](_chessacre-overview.drawio.svg)

## Setup

To start the game, each player receives:

- 2x pawns
- 1x king
- 1x queen
- 9 credits

White starts the game and places a figure on the board in the setup zone.

Players then go turn by turn and can either place or purchase a figure.

- As an exception, during the setup phase, all figures are placed directly in the setup zone (first 2 lines of the playing field). Note: During the game, recruited figures are placed in the recruitment zone.
- Once the king is placed he receives the protect ability. Therewith the king withstands one attack.

The setup ends once both players have placed all figures and do not want to recruit any further figures.
It is not required to spend all credits.
If one player is done early the other player can finish all remaining actions at once.

Once the setup is done white starts with the first regular turn.

## Actions

On every turn a player has 3 actions.
There are 2 types of actions available:

- [Move](#move)
- [Recruit](#recruit)

Once all three actions are done the player earns credits from certain actions:

| Action                | credits | Comment                                                                                                                                                                            |
|-----------------------|---------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Figure moved          | +1      | For each figure moved 1 credit is awarded. If a figure moves to attack another figure but this figure has a protection ability this counts as move (but not as kill).               |
| Converted figure      | +1      | A converted enemy is awarded with 1 credit. Credits are rewarded after the turn in which the enemy was converted; not in the turn the conversion started.                         |
| Conversion failed     | -1 / +1 | If the enemy successfully escapes from the conversion, he gains 1 credit and the player initiating the conversion loses 1 credit.                                            |
| Enemy killed          | +2      | Each enemy killed is rewarded with 2 credits. If a figure with a protect ability is successfully attacked this does not account for enemy killed and is not awarded with credits. |
| Reached enemy endzone | -1 / +1 | Steal 1 credit from your enemy. If your enemy has no credits left you get nothing. This is rewarded once; not every round a figure stands at the end zone |

The credits earned in this turn can be spent in the next turn.

### Move

Roll all 3 dice to determine which figures can be moved in this action.

| Die result | Figure |
|------------|--------|
| 1          | Pawn   |
| 2          | Knight |
| 3          | Bishop |
| 4          | Rook   |
| 5          | Queen  |
| 6          | King   |

Choose one movable figure whose type matches any of the three results. Only that figure moves; the other dice do not grant extra moves.

- If you can move a figure you must move it.
- If none of the rolled dice show a figure you can move, this action is over.

A figure can only move once per turn.

- Figures move just like in [regular chess](https://en.wikipedia.org/wiki/Chess#Movement) across the 8x8 board.
- If you move a figure that has an ability (explode or convert) you may use this ability within this action after moving.
- If you initially move a figure from the recruitment line the figure must stay within the red-lined spawn quarter.

Recruited figures must stay within their spawn quarter when initially moving.

- Figures in the recruitment zone may attack enemy figures as a first move if in range (spawn quarter).

A pawn that reaches the enemy end rank promotes to a recruitable non-pawn figure of its own colour.

- Killed figures must be resurrected beforehand to become recruitable; resurrection is not part of promotion.
- If no figures other than pawns are available, the pawn is removed without replacement.

In case the king is in check, you may use one of your three actions for a dice-free king move, once per turn.

- In this case there is no need to roll the dice.
- If you moved the king in a prior action through a dice roll you may move the king again.

The abilities explode and convert are gained when moving onto a marked field (not just passing it).

- Figures can only pick up abilities on the other half of the board (never on their side!).
- Pawns cannot pick up Explode or Convert.
- Figures can only have one ability at a time.
- If a figure already has an ability, its player chooses which one to keep and returns the other marker to the supply.
- There are 3 Explode markers, 3 Convert markers and 5 Protect markers in total. One Protect marker starts on each king, leaving 3 in the supply. If there are no markers left for an ability, the figure does not gain it.
- The ability is gained by equipping the figure with the ability marker.
- An ability gained during a move cannot be used in that same move.

Explode and Convert affect the eight squares immediately surrounding the attacking figure, including diagonals. At an edge, only squares on the board are affected; recruitment squares within range are included.

Using either ability consumes the attacking figure's ring. Return a used Explode ring to the supply. For Convert, place the ring on the target to mark the pending conversion; if the target escapes, it may keep that ring as its Convert ability.

Moving to a field on which the enemy stands attacks the enemy.

- If the enemy has a protect ability, the attacker stays where it started and the attacked figure loses the protect ability.
- If the enemy doesn't have the protect ability, the enemy is killed and the attacker gains a protect ability.
- Killing an enemy with Explode or converting one with Convert does not grant Protect. Award credits according to the action table above.
- If the enemy has an explode or convert ability the enemy is killed and the attacker may choose to gain the protect ability or the explode or convert ability from the enemy.

The following abilities are available:

| Ability | Available | Comment                                                                                                                                                                 |
|---------|-----------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Protect | 5         | Absorbs one attack, then returns to the supply. The attacker stays on its starting square. An ordinary capture grants Protect if a marker is available. One marker starts on each king. |
| Explode | 3         | Hits all friendly and enemy figures on the eight surrounding squares. The attacking figure survives. Protected figures lose Protect; unprotected figures are killed. |
| Convert | 3         | Choose one unprotected enemy on a surrounding square. If it has not escaped the range by the end of its next turn, remove it and replace it with a recruitable figure of the same type and opposite colour. If no replacement is available, remove it without replacement. Return the Convert marker to the supply on a successful conversion; an escaping target may keep it. A king targeted by Convert is in check and may use the special king move. Converting the king ends the game. |

### Recruit

The king can not be recruited, nor resurrected.
Any other figure can be recruited as described below:

| Figure   | Symbol                      | Cost          | Available          | Comments                                                                                                                                                                                                                |
|----------|-----------------------------|---------------|--------------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Queen    | ![Queen](_Chess_qlt45.svg)  | 7 + sacrifice | 2                  | The queen can be purchased like any other figure but requires a sacrifice. The sacrifice can be any own figure already in the game, except the king (duh!) and the pawn.                                                |
| Rook     | ![Rook](_Chess_rlt45.svg)   | 5             | 4                  |                                                                                                                                                                                                                         |
| Bishop   | ![Bishop](_Chess_blt45.svg) | 3             | 4                  |                                                                                                                                                                                                                         |
| Knight   | ![Knight](_Chess_nlt45.svg) | 3             | 4                  |                                                                                                                                                                                                                         |
| Pawn     | ![Pawn](_Chess_plt45.svg)   | 1             | 16                 | Pawns can move 2 fields once when leaving the recruitment line.                                                                                                                                                         |
| Resurrect |                             | 2             | All killed non-king figures | A killed non-king figure can be resurrected for 2 credits. Move it to the recruitable supply. Recruiting it requires another action and its normal recruitment cost, so bringing a killed figure back onto the board takes 2 actions. |

Recruiting a figure as an action includes:

- Choose a figure
- Spend the credits
- Place the figure at any free space on the recruitment line

## Links

Chess piece symbols used are from [wikipedia](https://commons.wikimedia.org/wiki/Category:SVG_chess_pieces).
