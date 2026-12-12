---
date: 2023-12-22
modified: 2026-12-12
description: Decode and inspect encoded data with CyberChef recipes.
tags:
- Tech
- Tools
---

# CyberChef

| What          | Where                                        |
|---------------|----------------------------------------------|
| Official Page | <https://gchq.github.io/CyberChef/>          |
| Source        | <https://github.com/gchq/CyberChef>          |
| Download      | <https://github.com/gchq/CyberChef/releases> |

Most operations process data in your browser, but network operations can transmit data. Inspect recipes before baking, use a trusted local copy for private samples, and do not share links containing sensitive input. Decoded code is data to inspect, not something to execute.

## Recipes

### Extract Code

This historical compact recipe is sample-specific, not JSON for the recipe importer. It filters for strings at least 258 characters long, drops a 559-byte prefix, and assumes Base64-encoded UTF-16LE text. Adjust those assumptions to the input. The final URL-extraction operation is disabled.

```txt
Strings('Single byte',258,'All printable chars (U)',false,false,false)
Find_/_Replace({'option':'Regex','string':'[\\[\\]_\\n]'},'',true,false,true,false)
Drop_bytes(0,559,false)
From_Base64('A-Za-z0-9+/=',true,false)
Decode_text('UTF-16LE (1200)')
Find_/_Replace({'option':'Regex','string':'[ \' ( ) + " ` ]'},'',true,false,true,false)
Find_/_Replace({'option':'Regex','string':'b2H_'},'http',true,false,true,false)
Extract_URLs(false,false,false/disabled)
```

### Extract base64, raw inflate and code beautify

Load the following JSON as a recipe. It assumes one matching Base64 payload containing **raw DEFLATE**, not gzip or zlib-wrapped data. If several strings match, extract the intended payload first rather than decoding unrelated matches together. Generic Code Beautify is for readability and may change code semantics.

```txt
[{"op":"Regular expression","args":["User defined","[a-zA-Z0-9+/=]{30,}",true,true,false,false,false,false,"List matches"]},{"op":"From Base64","args":["A-Za-z0-9+/=",true]},{"op":"Raw Inflate","args":[0,0,"Adaptive",false,false]},{"op":"Generic Code Beautify","args":[]}]
```

### Invoke-Obfuscation

This is a historical analysis recipe for a particular reversed, padded input, not a general PowerShell deobfuscator. Removing these characters can destroy legitimate syntax or URLs; retain the original and inspect every stage. Generic Code Beautify does not validate PowerShell.

```txt
[{"op":"Find / Replace","args":[{"option":"Regex","string":"\\^|\\\\|-|_|/|\\s"},"",true,false,true,false]},{"op":"Reverse","args":["Character"]},{"op":"Generic Code Beautify","args":[]},{"op":"Find / Replace","args":[{"option":"Regex","string":"http:(?!//)"},"http://",true,false,true,false]}]
```

### From CharCode

Decode decimal character-code sequences for analysis. For comma-separated input such as `72, 101, 108, 108, 111`, this recipe produces `Hello`:

```txt
[{"op":"Regular expression","args":["User defined","[0-9]{1,5}(?:\\s*,\\s*[0-9]{1,5})+",true,true,false,false,false,false,"List matches"]},{"op":"From Charcode","args":["Comma",10]}]
```

For space-separated input such as `72 101 108 108 111`, use **From Charcode** with delimiter **Space** and base **10** instead. Do not chain comma and space decoding unless the first output really contains another encoded layer. When multiple sequences match, decode them separately.

### Google ei timestamp

Some historical Google `ei` parameters contain a Unix-seconds timestamp in the first four bytes of a URL-safe Base64 payload, in little-endian order. This is an undocumented, changeable format, not a guaranteed timestamp for every Google URL or proof of when a user performed an action. Extract the parameter value, URL-decode it if necessary, and use:

```txt
[{"op":"From Base64","args":["A-Za-z0-9-_=",true]},{"op":"Take bytes","args":[0,4,false]},{"op":"To Hex","args":["None"]},{"op":"Swap endianness","args":["Hex",4,true]},{"op":"From Base","args":[16]},{"op":"From UNIX Timestamp","args":["Seconds (s)"]}]
```

Require at least four decoded bytes and sanity-check the result. Four bytes become eight hexadecimal characters; taking eight raw bytes would include unrelated fields.

## Easter eggs

The Konami Code notation `UUDDLRLRBA` means the key sequence **Up, Up, Down, Down, Left, Right, Left, Right, B, A**, not typing the letters U/D/L/R. Easter-egg behavior can vary by version.
