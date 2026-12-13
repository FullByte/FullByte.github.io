---
date: 2023-12-22
modified: 2023-12-22
description: A 3D-printed two-player Pac-Man board game with ghosts, power pills and dice.
tags:
- Making
- Games
---

# Pac-Man {#pac-man}

I built this using the [PacMan BoardGame files by lorinczroby](https://www.thingiverse.com/thing:5396911):

![Pac Man](_pacman1.webp)

![Pac Man](_pacman2.webp)

![Pac Man](_pacman3.webp)

## Rules

Players

- **Player 1:** Pac-Man
- **Player 2:** Ghosts

Starting the Game

- Player 1 (Pac-Man) starts. Players then alternate turns.
- Use two six-sided dice. A round consists of one Pac-Man turn followed by one Ghosts turn.

Objectives

- **Pac-Man's Goal:** Collect all four red pills or eat all four ghosts.
- **Ghosts' Goal:** Catch Pac-Man four times before either objective is completed.

Movement

- Each player rolls both dice and moves along the maze paths by their sum. The Ghosts player chooses one ghost to move.

Lives

- **Pac-Man:** Has four lives. Losing all lives results in game over.
- **Ghosts:** Each has one life, but there are four ghosts in total.

Board Presence

- Only one Pac-Man can be on the board at any time.
- All ghosts can be deployed on the board, but only one ghost can move at a time.

Respawning

- If Pac-Man is eaten by a ghost, it loses one life and respawns at the starting point if it has lives remaining.

Pac-Man's Superpowers

- Collecting a red pill or rolling doubles grants superpowers for the rest of the current round and all of the next round. Pac-Man can eat ghosts during that time.
- Rolling doubles also doubles that turn's movement: double six means 24 dots.
- Collecting another pill or rolling doubles while powered refreshes the duration through the end of the following round.
- Eaten ghosts do not respawn.
- Ghosts cannot eat Pac-Man while it has superpowers.

Dice Rolls

- Doubles means both dice show the same number.
- Pac-Man's doubles grant the movement and power effects above.
- The Ghosts player's doubles count as the normal sum, without extra movement or powers.

Winning the game

- Pac-Man wins immediately upon collecting the fourth red pill or eating the fourth ghost.
- Ghosts win by eating Pac-Man four times.
