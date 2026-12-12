---
date: 2025-09-15
modified: 2025-09-15
description: Minecraft save locations, version-specific Java commands, server administration, and block mechanics.
tags:
- Tech
- Tools
---

# Minecraft

Unless stated otherwise, commands and server properties below target **vanilla Java Edition 1.21.5**. Bedrock, plugins, and later Java releases differ. Check your exact version's `/help` and command completion; do not paste old item-NBT examples into current releases unchanged.

## Save Data

For older **Bedrock UWP** installations on Windows:

```txt
%LocalAppData%\Packages\Microsoft.MinecraftUWP_8wekyb3d8bbwe\LocalState\games\com.mojang\minecraftWorlds
```

Bedrock's **GDK migration from 1.21.120** moved storage under the following location; replace `<user-id>` with the actual account directory, and also check `shared` for shared/signed-out content:

```txt
%APPDATA%\Minecraft Bedrock\users\<user-id>\games\com.mojang\minecraftWorlds
%APPDATA%\Minecraft Bedrock\users\shared\games\com.mojang\minecraftWorlds
```

See the [official migration guidance](https://learn.microsoft.com/en-us/minecraft/creator/documents/gdkpcprojectfolder?view=minecraft-bedrock-stable). Preview uses a separate `Minecraft Bedrock Preview` root.

For the default Java Edition launcher profile:

```txt
%APPDATA%\.minecraft\saves
```

Custom launchers/profiles may use another game directory. Close the game or gracefully stop the server before copying a complete world; use Bedrock's world export where available. Keep independent backups before upgrades, mods, or region/NBT editing.

## Technical Details

### World Generation

- **Seed**: 64-bit integer that determines world generation
- **Chunks**: 16x16 horizontal columns spanning the dimension's height; chunk sections are 16x16x16
- **World Height**: The normal Overworld spans Y=-64 through Y=319 (1.18+), a height of 384 blocks
- **Bedrock Layer**: Generates near the Overworld bottom, not as one uniform layer
- **Build Limit**: Y=320 is the exclusive upper bound; Y=319 is the highest placeable block. Other dimensions and custom worlds differ.

### Performance & Optimization

#### JVM Arguments for Java Edition

Start with a simple, complete launch command, then measure before tuning memory/GC. Run in a dedicated server directory, using the Java version required by that release:

```bash
java -Xms1G -Xmx4G -jar server.jar nogui
```

Java 1.20.5–1.21.x requires Java 21; [Java Edition 26.1 requires Java 25](https://www.minecraft.net/en-us/article/minecraft-java-edition-26-1). Review the release-specific download instructions and EULA yourself. Leave RAM for the OS and non-heap allocations; copied GC flag bundles can be unsupported or counterproductive on a different JVM.

#### Server Properties Optimization

```properties
# server.properties
view-distance=10
simulation-distance=10
max-tick-time=60000
spawn-protection=16
enable-command-block=false
white-list=true
enforce-whitelist=true
```

These are Java server settings, not universal performance improvements. Lower view/simulation distance if measurement shows a need. `spawn-protection=0` disables spawn protection; whitelist enforcement does not enable the whitelist by itself. Add permitted players with `/whitelist add PlayerName`. Restart after editing properties.

### NBT Data Format

Minecraft uses Named Binary Tag (NBT) format for data storage:

- **TAG_Byte**: Single signed byte
- **TAG_Short**: Signed 16-bit integer
- **TAG_Int**: Signed 32-bit integer
- **TAG_Long**: Signed 64-bit integer
- **TAG_Float**: IEEE 754 single precision
- **TAG_Double**: IEEE 754 double precision
- **TAG_String**: Modified UTF-8 in Java's binary NBT; do not assume ordinary UTF-8 for every edition/format
- **TAG_List**: List of unnamed tags
- **TAG_Compound**: List of named tags
- **TAG_Byte_Array / TAG_Int_Array / TAG_Long_Array**: Typed arrays
- **TAG_End**: Terminates a compound

Java NBT is generally big-endian; Bedrock uses different little-endian variants and LevelDB world storage. SNBT is the textual form used in Java commands, not the on-disk compression/container format.

### Redstone Engineering

#### Signal Strength

- **Power Level**: 0-15 (redstone dust weakens by 1 every block)
- **Maximum Range**: 15 blocks without repeater
- **Repeater Delay**: 1-4 redstone ticks (0.1-0.4 seconds)

#### Logic Gates

```txt
NOT Gate: Output is on only when the input is off (torch inverter)
AND Gate: Output is on only when both inputs are on
OR Gate: Output is on when at least one input is on
XOR Gate: Output is on when exactly one of two inputs is on
```

Simply joining two dust inputs makes an OR connection, not an AND gate. Use isolated inputs and appropriate inversion for AND/XOR circuits.

### Server Administration

#### Essential Commands

Performance commands depend on server software/plugins:

```text
/tps
/lag
/mspt
```

These are **not vanilla commands**. Vanilla Java offers `/debug start` and `/debug stop` for profiling; supporting servers may provide Spark or other profilers. Normal simulation targets 20 ticks/second, with about 50 ms available per tick.

```text
# World management
/gamerule randomTickSpeed 3    # Java default random block ticks, not server TPS
/gamerule doDaylightCycle false # Stop time
/weather clear 1000000         # Clear weather

# Online backup preparation (dedicated Java server)
/save-off
/save-all flush
# Take an external world snapshot/copy here, then ALWAYS re-enable saving:
/save-on
```

Prefer a graceful server stop for a consistent full backup. If using online copying, ensure `/save-on` runs even when the external backup fails; this sequence does not freeze player activity or plugin databases.

### Security

```properties
# Prevent griefing
online-mode=true
white-list=true
enforce-whitelist=true
spawn-protection=16
enable-command-block=false
enable-rcon=false
enable-query=false
broadcast-rcon-to-ops=false

# Capacity/default limits, not anti-griefing guarantees
max-players=20
rate-limit=0
max-world-size=29999984
```

Spawn protection is limited to the Overworld spawn area and depends on operator configuration; it is not general region protection. `rate-limit=0` disables that limiter. Keep admin permissions minimal, patch the server/plugins, and restrict network access. If RCON is required, keep it on a trusted network/tunnel; its protocol is not encrypted.

### Useful Tools

- **MCA Selector**: Edit Java region files offline
- **NBTExplorer**: View/edit NBT data
- **Chunky**: Pre-generate world chunks
- **WorldEdit**: In-game world editing
- **Litematica**: Schematic mod for building

Check edition, loader, and version compatibility. Make a backup before editing worlds; mods/plugins are not built into vanilla Minecraft.

## Creative Mode Cheat Codes

### Basic Cheats

Requires cheats enabled or suitable operator permissions. `@p` selects the nearest player relative to the command's execution position, which is especially important in command blocks.

```text
# Game Mode Changes
/gamemode creative          # Switch to creative mode
/gamemode survival          # Switch to survival mode
/gamemode spectator         # Switch to spectator mode
/gamemode adventure         # Switch to adventure mode

# Time & Weather
/time set day               # Set time to day (1000)
/time set noon              # Set time to noon (6000)
/time set night             # Set time to night (13000)
/time set midnight          # Set time to midnight (18000)
/weather clear              # Clear weather
/weather rain               # Make it rain
/weather thunder            # Make it storm

# Player Management (vanilla Java)
/effect give @p minecraft:instant_health 1 10
/effect give @p minecraft:saturation 1 10
/give @p minecraft:diamond 64    # Give 64 diamonds
/xp add @p 1000             # Add 1000 XP points

# World Manipulation
/fill ~-5 ~-1 ~-5 ~5 ~-1 ~5 minecraft:glass    # Create glass platform
/setblock ~ ~-1 ~ minecraft:bedrock             # Place bedrock below you
/clone 0 0 0 10 10 10 20 20 20                 # Copy area
/tp @p 0 100 0              # Teleport to coordinates
/tp @p ~ ~10 ~              # Teleport 10 blocks up
```

The original shortcuts below are **plugin/server-specific**, not vanilla cheats. Creative flight is toggled through movement controls, not `/fly`:

```text
/heal
/feed
/fly
/god
```

### Advanced Cheats

Modern item components (**Java 1.21.5 syntax**):

```text
/give @p minecraft:diamond_sword[minecraft:enchantments={"minecraft:sharpness":5}]
/give @p minecraft:bow[minecraft:enchantments={"minecraft:infinity":1,"minecraft:power":5}]
/give @p minecraft:elytra[minecraft:enchantments={"minecraft:unbreaking":3}]
```

Historical item-NBT examples for **Java 1.20.4 and earlier** (not Bedrock; extreme levels can be clamped or behave unexpectedly):

```text
/give @p minecraft:diamond_sword{Enchantments:[{id:"sharpness",lvl:32767}]}
/give @p minecraft:bow{Enchantments:[{id:"infinity",lvl:1},{id:"power",lvl:10}]}
/give @p minecraft:elytra{Enchantments:[{id:"unbreaking",lvl:10}]}
```

```text
# Mob Spawning
/summon minecraft:zombie ~ ~ ~ {IsBaby:1b}      # Spawn baby zombie
/summon minecraft:horse ~ ~ ~ {Tame:1b}         # Tamed flag alone does not assign an owner/saddle
/summon minecraft:villager ~ ~ ~ {VillagerData:{type:"minecraft:plains",profession:"minecraft:librarian",level:1}}

# World Generation
/locate structure minecraft:stronghold          # Find nearest stronghold
/locate biome minecraft:mushroom_fields         # Find mushroom island
/forceload add ~ ~                              # Keep chunk loaded
```

Use `/forceload remove ~ ~` when done. Location commands and item-component schemas differ between releases; see the [1.21.5 release notes](https://www.minecraft.net/en-us/article/minecraft-java-edition-1-21-5).

## Block Functions & Hidden Mechanics

### Fishing Mechanics

#### How to Fish Effectively

```txt
Requirements:
- Fishing rod
- Water (small pools permit ordinary fishing, but not necessarily treasure)
- Patience and timing

Technique:
1. Cast line into water (right-click)
2. Watch for bobber to go underwater
3. Listen for splash sound
4. Right-click immediately when bobber dips
5. Items will fly toward you
```

For **Java treasure fishing**, the bobber must meet the open-water rule in a 5x4x5 vicinity: two blocks horizontally in each direction, appropriate source-water layers below, and unobstructed air/lily-pad layers above. Flowing water or colliding blocks can disqualify it. A 1x1 pool is not a treasure-fishing setup; see [fishing mechanics](https://minecraft.wiki/w/Fishing). Bedrock's treasure rules differ.

#### Fishing Loot Tables

- **Fish**: 85% chance (cod, salmon, tropical fish, pufferfish)
- **Treasure**: 5% chance (enchanted books, name tags, saddles, nautilus shells)
- **Junk**: 10% chance (leather boots, bowls, sticks, string)

These are the unenchanted baseline weights when treasure is available, not fixed odds for every location/enchantment/edition.

#### Fishing Enchantments

- **Luck of the Sea**: Increases treasure chance
- **Lure**: Decreases time between catches
- **Unbreaking**: Increases rod durability

### Portal Creation

#### Nether Portal

```txt
Materials: 14 obsidian blocks (minimum 10)
Size: 4x5 minimum outer frame; up to 23x23 outer dimensions
Activation: Flint and steel or fire charge

Construction:
1. Build rectangular frame of obsidian
2. Light the inside with flint and steel
3. Purple particles = active portal
```

#### End Portal

```txt
Materials: 12 Eyes of Ender
Location: Stronghold portal room in normal Survival play
Process:
1. Find stronghold using Eyes of Ender
2. Locate portal room
3. Fill empty frame slots with Eyes of Ender
4. Portal activates automatically when complete
```

Some frames may already contain eyes, so fewer than 12 may be needed. In Creative, correctly oriented portal frames can also form a portal; every frame must face inward.

#### Portal between two coordinates

Give yourself a command block

```txt
/give @p command_block
```

This is a **Java command-block warp**, not a dimension portal. Place an impulse command block connected to a pressure plate/button at your entrance. This area must be loaded and command blocks enabled on the server.

Enter this command

```txt
execute positioned PORTALX PORTALY PORTALZ as @a[distance=..1.5] run tp @s DESTX DESTY DESTZ
```

Adjust coordinates:

- PORTALX/Y/Z = coordinates of the portal
- DESTX/Y/Z = coordinates where you want to teleport

Set the command block

- Block Type: Impulse
- Condition: Unconditional
- Redstone: Needs Redstone

It teleports players inside the entrance radius when triggered, not an unrelated nearest player elsewhere. Build a second entrance for the return journey, but place each destination **outside both entrance trigger zones and off the other pressure plate** to prevent immediate bouncing. Do not switch to a repeating, always-active block without per-player cooldown logic.

### Advanced Block Mechanics

#### Redstone Components

**Comparator Functions:**

- **Compare Mode**: Passes rear strength when it is at least the strongest side input; otherwise outputs 0
- **Subtract Mode**: Outputs max(rear strength - strongest side strength, 0)
- **Container Reading**: Outputs signal based on fullness

**Observer Block:**

- Detects block updates in front of it
- Outputs a 2-game-tick pulse (1 redstone tick, about 0.1 seconds at normal speed)
- Can detect block state changes, not just placement

#### Water Mechanics

**Water Logging:**

- Stairs, slabs, fences can hold water
- Allows complex water features
- Retains source water; outward flow depends on the block shape and surroundings

**Bubble Columns:**

- **Soul Sand**: Creates upward bubble column (lifts entities)
- **Magma Block**: Creates downward bubble column (pulls entities down)
- Needs a vertical column of water source blocks above the soul sand/magma, not merely flowing water

#### Honey Block Properties

- **Sticky Movement**: Moves adjacent blocks when pushed
- **Sliding**: Sliding down a side slows the fall and avoids fall damage; landing on top reduces damage by 80%, not to zero
- **Redstone Power**: Nonconductive in Java; conductive in Bedrock
- **Jump Reduction**: Greatly reduces jump height (not merely by half)

#### Scaffolding Mechanics

- **Dynamic Support**: Can extend six blocks horizontally from a vertically supported column; unsupported scaffolding falls/breaks
- **Climbing**: Use jump to climb and sneak to descend
- **Bottom-up Breaking**: Removing support collapses dependent scaffolding
- **Side Placement**: Can be placed on sides of other scaffolding

### Hidden Block Interactions

#### Cauldron Uses

```txt
- Store water, lava, or powder snow
- Clean leather armor (removes dye)
- Fill/empty compatible bottles and buckets (not arbitrary cauldron contents)
- Extinguish fire on entities
- Clean banners (removes patterns)
- Clean shulker boxes (removes dye)
```

Cauldron interactions are edition-specific: potion storage and dyeing leather in a cauldron are Bedrock features. Water cleans dyed items and can extinguish burning entities; do not assume a lava cauldron is safe to enter.

#### Composter Mechanics

```txt
Example chances to increase the compost level:
- 30%: Wheat seeds, oak saplings, oak leaves
- 50%: Melon slices, sugar cane
- 65%: Wheat, apples, poppies
- 85%: Baked potatoes, bread, cookies, hay bales, nether wart blocks
- 100%: Pumpkin pie, cake
```

The first layer always succeeds for accepted items; these percentages are not bone-meal yields. Check the [full composting table](https://minecraft.wiki/w/Composter) for item/edition differences.

#### Bell Functions

- **Raid Detection**: In Java, ringing near raiders can reveal them with glowing; this is not an unconditional all-mob detector
- **Villager Gathering**: Ringing is an alarm that sends nearby villagers toward beds; it does not summon them to the bell
- **Schedule**: Villagers gather at bells during certain times
- **Redstone**: Can be activated with redstone signal

#### Lectern Features

- **Book Storage**: Holds written books and book & quill
- **Page Reading**: Interact to read and use the book's page controls
- **Redstone Output**: Emits signal based on current page
- **Comparator Compatible**: Java output is `floor(1 + 14 * (page - 1) / (pages - 1))` for multi-page books, not the page number; a one-page book outputs 15. Bedrock displays page spreads differently.

### Creative Building Tricks

#### Invisible Item Frames

Java 1.21.5 item-component example:

```text
/give @p minecraft:item_frame[minecraft:entity_data={id:"minecraft:item_frame",Invisible:1b}]
```

Historical Java 1.20.4 and earlier:

```text
/give @p minecraft:item_frame{EntityTag:{Invisible:1b}}
```

#### Custom Player Heads

Java 1.21.5 (replace `PlayerName` with a real profile name):

```text
/give @p minecraft:player_head[minecraft:profile={name:"PlayerName"}]
```

Historical Java 1.20.4 and earlier:

```text
/give @p minecraft:player_head{SkullOwner:"PlayerName"}
```

#### Barrier Blocks

```text
/give @p minecraft:barrier    # Invisible barrier; not normally breakable in Survival
```

#### Structure Blocks

```txt
Save Mode: Save structures to files
Load Mode: Load saved structures
Corner Mode: Mark structure boundaries
Data Mode: Special world-generation metadata markers, not arbitrary /function execution
```

### Mob Behavior Secrets

#### Villager Trading

- **Reputation System**: Affects prices (attack villagers = higher prices)
- **Gossip Mechanics**: Villagers share reputation information
- **Profession Blocks**: Untraded villagers can change professions/offers by losing and reclaiming workstations; trading locks them. Nitwits cannot take jobs.
- **Time-of-Day**: Restock up to twice per day when they can access their workstation; not guaranteed merely by waiting

#### Wolf/Dog Mechanics

- **Healing**: Feed suitable meat to heal a tamed wolf; foods/values differ by edition/version
- **Sitting**: Right-click to sit/stand
- **Teleporting**: Tamed wolves can teleport when sufficiently far from their owner (around 12 blocks), subject to valid space and restrictions such as sitting, being leashed, or riding
- **Pack Behavior**: Angry wolves call nearby wolves to help
