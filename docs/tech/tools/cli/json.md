---
date: 2023-12-22
modified: 2023-12-22
description: Query JSON with jq and convert command output to JSON with jc.
tags:
- Tech
- Tools
---

# JSON Tools

``` txt
           `:+osyyyso+/:`
        :smNNNmmmddddhhhmds:
     .oNNNNNmmmddddhhhyyyymMNs.
    oNNNNNmmmddddhhhyyyyssshMMMs`
  .dNNNNmmmddmmmdyyyyysssooohMMMm.
 `mNNNmmmmmNMMMy-  .+ssoooo++NMMMN.
 yNNmmmdmMMMMN-      .ooo+++/dMMMMd
-NmmmddmMMMMM:        .+++///yMMMMM-
+mmddddMMMMMm          /////:yMMMMM+
+ddddhdMMMMMm          ///:::mMMMMM+
-ddhhhdMMMMMM-        `/::::yMMMMMM-
 shhyyhMMMMMMm-      `:::::hMMMMMMh
 .yyyyyNMMMMMMMs.  `-:::/yNMMMMMMm`
  .ossshMMMMMMMMMmhyyydNMMMMMMMMd.
    :ooodMMMMMMMMMMMMMMMMMMMMMNo
     `:++yNMMMMMMMMMMMMMMMMMNs.
        .-/ymMMMMMMMMMMMMmy:
            `-/oyhhhys+:`
```

## JQ

[jq](https://jqlang.org/) is a command-line JSON processor; see the [manual](https://jqlang.org/manual/) and [installation instructions](https://jqlang.org/download/).

Pretty-print and validate JSON, or extract one field from each array item:

``` sh
jq '.' input.json
jq -r '.items[].name' input.json
```

The second command expects an object with an `items` array. `-r` prints strings without JSON quotes. Use `jq -e` when a check's exit status must distinguish a false/null result or no result from success; plain `jq` already reports malformed JSON.

## JC

[jc](https://github.com/kellyjonbrazil/jc) converts supported command output into JSON. It does not make arbitrary text valid JSON; select the parser for the producing command. Install it in a dedicated Python environment with `python -m pip install jc`.

Example for Bash, with `dig`, `jc` and `jq` installed. `pipefail` exposes failures in earlier pipeline stages:

``` bash
set -o pipefail
dig 0xfab1.net A | jc --dig | jq -r '.[].answer[]? | select(.type == "A") | .data'
```

The `dig` parser returns an array of response objects. An absent answer section produces no addresses, rather than an iteration error; this is not proof that the domain exists or DNS succeeded. Inspect `.status` (such as `NOERROR` or `NXDOMAIN`) separately when diagnosing DNS.

Historical example output (actual DNS records can change):

``` txt
185.199.108.153
185.199.109.153
185.199.110.153
185.199.111.153
```

These quoting examples target Unix shells/Git Bash. CMD uses double quotes around jq filters; PowerShell's handling of embedded double quotes differs between versions. A filter file (`jq -f filter.jq input.json`) avoids that quoting problem.
