---
date: 2023-12-22
modified: 2023-12-22
description: Generate insect-like avatars from a Context Free grammar and automate batches with PowerShell.
tags:
- Tech
- Art
---

# Context Free Art
<!-- markdownlint-disable MD010 -->

Context Free generates images from written instructions called a grammar. Recursive rules, geometric transformations, and random choices can turn a compact `.cfdg` file into a detailed image.

| What          | Where                                         |
|---------------|-----------------------------------------------|
| Official Page | <https://www.contextfreeart.org>              |
| Source        | <https://github.com/MtnViewJohn/context-free> |

## Avatar

One of my favorite creations with Context Free is [insectivore](https://www.contextfreeart.org/gallery/view.php?id=3215) by [kipling](https://www.contextfreeart.org/gallery/search.php?by=kipling)

I shortened the code and modified some values to create unique avatars with a consistent look for online accounts. Generating them on demand was impractical, so I pre-created a batch and moved each avatar to "used" after uploading it.

Save this Context Free 3 grammar as `avatar.cfdg`:

``` cfdg
startshape X
CF::Background = [hue 180 sat 0.2 b -0.6]

shape X{
	loop i=30 [] {
		phi=(i+.5)*180/30
		rtwist=0..1
		Mtheta=floor(60/2*sin(phi))
		loop j=Mtheta [] {
			theta=(j+ rtwist)*360/Mtheta
			CELL(sin(phi)*cos(theta), sin(phi)*sin(theta), cos(phi), sin(phi))[] }}}

shape CELL(number xx, number yy, number zz, number xy) {
	BUMP(.8)[s .45 .45 .45 x xx y yy z zz h 80 sat .6]
	BUMP(0.2)[s .12 .12 0 x (1.1*xx) y (1.1*yy) z (1.1*zz) b 0 a -.95]
	SPIKE(xy,12,0)[[ x (1.1*xx) y (1.1*yy) z (1.1*zz) r atan2(yy,xx) s .08 .08 zz sat 1 h -20..0]]
	loop 88 [] CIRCLE[[x -.2 .. .2 y -.2 .. .2 x xx y yy z zz s .008 .. .015 a -.75 .. -.85]]}

shape BUMP(number target_b ){
	CIRCLE[z -2]
	BUMP(=)[s .98 .98 .95 b .02 target_b a -.05]}

shape SPIKE(number dir,number stretch,curl)
	rule 30{ SPOT[] SPIKE(=)[[z 1 x (stretch*dir) s  (1-0.02) (1-1.5*0.02) (1-0.02) x (-stretch*dir) z -1 sat .2 b .1 r (curl*0.02*20) a (-1*0.02)]] }
	rule { SPIKE(dir, stretch,-20)[h 10] }
	rule { SPIKE(dir, stretch,5)[] }
	rule { SPIKE(dir, stretch,20)[h 5] }
	rule .2 { SPIKE(=)[r -10] SPIKE(=)[r 10 f 0] }
    
shape SPOT
	rule 9 {CIRCLE[]}
	rule 1 {CIRCLE[b -.2]}
	rule 2 {SPOT[] CIRCLE[a -.5 b 1 s .5 sat -1]}
```

### Generate a Batch

Save the following as a `.ps1` script beside `avatar.cfdg` and `ContextFreeCLI.exe`. Paths are based on the script's directory, so it can be run from another working directory. Unique filenames prevent batches from overwriting one another, and a failed render stops the batch.

``` ps1
function GenerateAvatars (
    [string] $InputFile,
    [string] $OutputPrefix,
    [ValidateRange(0, 2147483647)] [int] $Amount
) {
    $ContextFreeCLI = Join-Path $PSScriptRoot 'ContextFreeCLI.exe'
    $InputFile = Join-Path $PSScriptRoot $InputFile

    if (-not (Test-Path -LiteralPath $ContextFreeCLI -PathType Leaf)) {
        throw "Context Free CLI not found: $ContextFreeCLI"
    }
    if (-not (Test-Path -LiteralPath $InputFile -PathType Leaf)) {
        throw "Grammar file not found: $InputFile"
    }

    for ($Index = 0; $Index -lt $Amount; $Index++) {
        $Name = '{0}_{1}.png' -f $OutputPrefix, [guid]::NewGuid().ToString('N')
        $OutputFile = Join-Path $PSScriptRoot $Name
        $AllArgs = @('/s666', '/c', $InputFile, $OutputFile)
        & $ContextFreeCLI @AllArgs
        if ($LASTEXITCODE -ne 0) {
            throw "Context Free render failed with exit code $LASTEXITCODE for $OutputFile"
        }
    }
}

GenerateAvatars "avatar.cfdg" "avatar" 10
```

`/s666` sets a 666x666 rendering canvas; `/c` crops the output, so the saved dimensions can be smaller. The CLI chooses a random variation by default. Add a fixed variation such as `/vABCDEF` to `$AllArgs` to reproduce a particular result. See the [CLI reference](https://github.com/MtnViewJohn/context-free/blob/main/cfdg.1).

### Results

Here are some examples of how the results vary:

|                                           |                                           |                                           |
|-------------------------------------------|-------------------------------------------|-------------------------------------------|
| ![Example1](avatar_16130457751894587.webp) | ![Example2](avatar_16130458343669508.webp) | ![Example3](avatar_16130458978945522.webp) |
| ![Example4](avatar_16130459003464671.webp) | ![Example5](avatar_16130459025078332.webp) | ![Example6](avatar_16130459046500233.webp) |
| ![Example7](avatar_16130459068091189.webp) | ![Example8](avatar_16130459090147486.webp) | ![Example9](avatar_16130459112149794.webp) |
