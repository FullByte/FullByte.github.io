---
date: 2023-12-22
modified: 2023-12-22
description: Render QR codes as terminal text and store their ASCII-encoded rows in DNS TXT records
tags:
- Tech
- Art
---

# Text QR Codes

## libqrencode

### Install

On Debian or Ubuntu, install the command-line tool and the DNS lookup tool:

``` sh
sudo apt update
sudo apt install qrencode dnsutils
```

For a source build of [libqrencode](https://github.com/fukuchi/libqrencode), install the build dependencies first. The following commands target Linux:

``` sh
sudo apt install build-essential autoconf automake libtool pkg-config libpng-dev
```

The Autotools and CMake builds are alternatives. A Git checkout needs `autogen.sh`; release tarballs normally already contain `configure`.

``` sh
git clone https://github.com/fukuchi/libqrencode.git
cd libqrencode/
./autogen.sh
./configure
make
sudo make install
sudo ldconfig
qrencode --version
```

Alternatively, from the source directory, use an out-of-source CMake build:

``` sh
sudo apt install cmake
cmake -S . -B build
cmake --build build
sudo cmake --install build
sudo ldconfig
```

### Terminal output

`ASCIIi` uses spaces and `#`; `UTF8` and `UTF8i` use Unicode block characters to pack two module rows into one terminal line. The `i` variants invert the foreground/background mapping.

These are the original compact output examples. Padding and the chosen QR mask can differ between versions and formats. Use a monospaced terminal font with Unicode block support for the UTF-8 variants.

``` sh
qrencode -t ASCIIi 'https://0xfab1.net'
```

``` txt
##########################################################
##########################################################
####              ####      ##  ########              ####
####  ##########  ########    ##  ##  ##  ##########  ####
####  ##      ##  ####      ######    ##  ##      ##  ####
####  ##      ##  ##  ##    ####  ##  ##  ##      ##  ####
####  ##      ##  ##  ##  ##    ####  ##  ##      ##  ####
####  ##########  ####    ####    ######  ##########  ####
####              ##  ##  ##  ##  ##  ##              ####
######################  ####    ##    ####################
####    ######      ##    ##  ##  ##########    ##########
####    ######  ####  ##  ######    ##  ##          ######
######    ######    ##  ##    ####  ##########  ##    ####
########      ##########    ####      ##  ####  ####  ####
####  ########      ##    ####    ##  ##  ##########  ####
####  ##      ######  ##  ##        ##############  ######
####  ######  ##      ########                  ##    ####
####  ##  ####  ##  ##    ##      ##  ####  ##    ##  ####
####  ####            ##  ##  ##              ##  ########
####################  ##  ########    ######  ############
####              ##  ######      ##  ##  ##  ######  ####
####  ##########  ##    ##  ####  ##  ######  ############
####  ##      ##  ####      ######            ##  ##  ####
####  ##      ##  ##########    ######    ########    ####
####  ##      ##  ####    ####      ##########    ##  ####
####  ##########  ##      ##    ####  ##      ######  ####
####              ##  ####      ####  ##  ####  ####  ####
##########################################################
##########################################################
```

``` sh
qrencode -t UTF8 'https://0xfab1.net'
```

``` txt
█████████████████████████████
██ ▄▄▄▄▄ ██▄▄ ▀▄▀█▀█ ▄▄▄▄▄ ██
██ █   █ █▀▄  ██▀▄ █ █   █ ██
██ █▄▄▄█ █▄▀ █▄ ▀█▄█ █▄▄▄█ ██
██▄▄▄▄▄▄▄█▄▀▄█ ▀▄▀ █▄▄▄▄▄▄▄██
██  ███ ▄▄▀▄ █▄█ ▀█▀█▀  ▀▀███
███▄ ▀▀█▄▄█▄▀ ▄█▀ ▀█▀██ █▄ ██
██ █▀▀▀▄▄▄▀▄ █▀  ▀▄█▄████▀▄██
██ █▀█▄▀▄ ▄▀▀█▀  ▄ ▄▄ ▄ ▀▄ ██
██▄██▄▄▄▄▄ █ █▄█▄  ▄▄▄ █▄████
██ ▄▄▄▄▄ █ ▀█▀▄▄ █ █▄█ ███▄██
██ █   █ ██▄▄▄▀▀█▄▄  ▄▄█▄▀ ██
██ █▄▄▄█ █▀  █▀ ▄▄▀█▀▀▀▄▄█ ██
██▄▄▄▄▄▄▄█▄██▄▄▄██▄█▄██▄██▄██
█████████████████████████████
```

``` sh
qrencode -t UTF8i 'https://0xfab1.net'
```

``` txt
█▀▀▀▀▀█  ▀▀█▄▀▄ ▄ █▀▀▀▀▀█
█ ███ █ ▄▀██  ▄▀█ █ ███ █
█ ▀▀▀ █ ▀▄█ ▀█▄ ▀ █ ▀▀▀ █
▀▀▀▀▀▀▀ ▀▄▀ █▄▀▄█ ▀▀▀▀▀▀▀
██   █▀▀▄▀█ ▀ █▄ ▄ ▄██▄▄ 
 ▀█▄▄ ▀▀ ▀▄█▀ ▄█▄ ▄  █ ▀█
█ ▄▄▄▀▀▀▄▀█ ▄██▄▀ ▀    ▄▀
█ ▄ ▀▄▀█▀▄▄ ▄██▀█▀▀█▀█▄▀█
▀  ▀▀▀▀▀█ █ ▀ ▀██▀▀▀█ ▀  
█▀▀▀▀▀█ █▄ ▄▀▀█ █ ▀ █   ▀
█ ███ █  ▀▀▀▄▄ ▀▀██▀▀ ▀▄█
█ ▀▀▀ █ ▄██ ▄█▀▀▄ ▄▄▄▀▀ █
▀▀▀▀▀▀▀ ▀  ▀▀▀  ▀ ▀  ▀  ▀
```

## QR Code as DNS TXT records

Why save a QR code in a DNS TXT record and retrieve it whenever, instead of generating it? Because you can :)

A TXT record contains one or more strings of up to **255 bytes** each. Quotes are zone-file syntax, not part of the stored data. Mapping the block characters to `A` through `D` makes each character one ASCII byte; join all chunks of a single record in order when reading it.

### Encode the rows

In Bash, generate the QR text with an explicit four-module margin, map it to ASCII, and record the row width before removing newlines:

``` bash
set -euo pipefail
qrencode -t UTF8i -m 4 -l L 'https://0xfab1.net' |
  sed 's/█/A/g; s/▀/B/g; s/▄/C/g; s/ /D/g' > qr-ascii.txt
width=$(head -n 1 qr-ascii.txt | tr -d '\r\n' | wc -c)
printf 'Row width for the readers: %s\n' "$width"
tr -d '\r\n' < qr-ascii.txt > qr-payload.txt
```

The readers below use width **33**, matching the original record shown here. Different input, QR versions, or margins can change that width. The original encoded payload has 561 characters: 17 terminal rows of 33 characters.

```txt
DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDABBBBBADDBBACBCDCDABBBBBADDDDDDDDADAAADADCBAADDCBADADAAADADDDDDDDDADBBBDADBCADBACDBDADBBBDADDDDDDDDBBBBBBBDBCBDACBCADBBBBBBBDDDDDDDDAADDDABBCBADBDACDCDCAACCDDDDDDDDDDBACCDBBDBCABDCACDCDDADBADDDDDDDDADCCCBBBCBADCAACBDBDDDDCBDDDDDDDDADCDBCBABCCDCAABABBABACBADDDDDDDDBDDBBBBBADADBDBAABBBADBDDDDDDDDDDABBBBBADACDCBBADADBDADDDBDDDDDDDDADAAADADDBBBCCDBBAABBDBCADDDDDDDDADBBBDADCAADCABBCDCCCBBDADDDDDDDDBBBBBBBDBDDBBBDDBDBDDBDDBDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD
```

### Publish one TXT record

Split the ASCII payload into quoted strings of at most 255 bytes and format a zone-file record:

``` bash
printf 'qr 10800 IN TXT '
LC_ALL=C fold -w 255 < qr-payload.txt | sed 's/.*/"&"/' | tr '\n' ' '
printf '\n'
```

The quoted chunks belong to **one TXT record**, not separate records. The original zone entry for `qr.0xfab1.net` uses four smaller chunks; those boundaries are equally valid:

```txt
qr 10800 IN TXT "DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDABBBBBADDBBACBCDCDABBBBBADDDDDDDDADAAADADCBAADDCBADADAAADADDDDDDDDADBBBDADBCADBA" "CDBDADBBBDADDDDDDDDBBBBBBBDBCBDACBCADBBBBBBBDDDDDDDDAADDDABBCBADBDACDCDCAACCDDDDDDDDDDBACCDBBDBCABDCACDCDDADBADDDDDDDDADCCCBBBCBADCAACBDBDDDDCBDDDDDDD" "DADCDBCBABCCDCAABABBABACBADDDDDDDDBDDBBBBBADADBDBAABBBADBDDDDDDDDDDABBBBBADACDCBBADADBDADDDBDDDDDDDDADAAADADDBBBCCDBBAABBDBCADDDDDDDDADBBBDADCAADCABBC" "DCCCBBDADDDDDDDDBBBBBBBDBDDBBBDDBDBDDBDDBDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD"
```

### Read with dig

This Bash reader expects one TXT answer line at the name. It joins its quoted chunks, validates the alphabet and width, then restores the block characters:

``` bash
set -euo pipefail
answer=$(dig +short TXT qr.0xfab1.net)
if [ -z "$answer" ] || [ "$(printf '%s\n' "$answer" | wc -l)" -ne 1 ]; then
  printf 'Expected exactly one TXT answer line\n' >&2
  exit 1
fi
encoded=$(printf '%s' "$answer" | tr -d '"[:space:]')
case "$encoded" in
  ''|*[!ABCD]*) printf 'Unexpected TXT payload\n' >&2; exit 1 ;;
esac
width=33
if [ "$((${#encoded} % width))" -ne 0 ]; then
  printf 'TXT payload length does not match the row width\n' >&2
  exit 1
fi
printf '%s\n' "$encoded" | LC_ALL=C fold -w "$width" |
  sed 's/A/█/g; s/B/▀/g; s/C/▄/g; s/D/ /g'
```

The original output below includes the restored blank margin rows:

```txt


    █▀▀▀▀▀█  ▀▀█▄▀▄ ▄ █▀▀▀▀▀█
    █ ███ █ ▄▀██  ▄▀█ █ ███ █
    █ ▀▀▀ █ ▀▄█ ▀█▄ ▀ █ ▀▀▀ █
    ▀▀▀▀▀▀▀ ▀▄▀ █▄▀▄█ ▀▀▀▀▀▀▀
    ██   █▀▀▄▀█ ▀ █▄ ▄ ▄██▄▄
     ▀█▄▄ ▀▀ ▀▄█▀ ▄█▄ ▄  █ ▀█
    █ ▄▄▄▀▀▀▄▀█ ▄██▄▀ ▀    ▄▀
    █ ▄ ▀▄▀█▀▄▄ ▄██▀█▀▀█▀█▄▀█
    ▀  ▀▀▀▀▀█ █ ▀ ▀██▀▀▀█ ▀
    █▀▀▀▀▀█ █▄ ▄▀▀█ █ ▀ █   ▀
    █ ███ █  ▀▀▀▄▄ ▀▀██▀▀ ▀▄█
    █ ▀▀▀ █ ▄██ ▄█▀▀▄ ▄▄▄▀▀ █
    ▀▀▀▀▀▀▀ ▀  ▀▀▀  ▀ ▀  ▀  ▀

```

### Read with PowerShell

On Windows, `Resolve-DnsName` exposes the TXT chunks in **Strings**, not a JSON `SyncRoot` field. Join those strings from one record, then insert real newlines. The double-quoted PowerShell newline in the replacement is intentional; a single-quoted backtick-n would be printed literally.

``` ps1
$records = @(Resolve-DnsName -Name qr.0xfab1.net -Type TXT -ErrorAction Stop |
  Where-Object Type -eq TXT)
if ($records.Count -ne 1) {
  throw "Expected exactly one TXT record"
}
$encoded = $records[0].Strings -join ''
$width = 33
if ($encoded -notmatch '\A[ABCD]+\z' -or $encoded.Length % $width -ne 0) {
  throw "TXT payload is invalid or does not match the row width"
}
$rows = $encoded -replace ".{$width}", ('$0' + "`n")
$rows -replace 'A', '█' -replace 'B', '▀' -replace 'C', '▄' -replace 'D', ' '
```
