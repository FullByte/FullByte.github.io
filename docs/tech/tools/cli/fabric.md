---
date: 2024-06-21
modified: 2024-06-21
description: Pass text to fabric
tags:
- Tech
- Tools
---

# Fabric

This is Daniel Miessler's AI prompt framework, not the Python SSH library of the same name. The current CLI is written in Go.

| What          | Where                                  |
| ------------- | -------------------------------------- |
| Source        | <https://github.com/danielmiessler/fabric> |

Install a current release using the upstream instructions, then run `fabric --setup` to configure providers, models and patterns. Some package managers install the command as `fabric-ai`; substitute that name where needed. Check `fabric --help` and `fabric --listpatterns` for your installed version.

Inputs and retrieved content are sent to the configured model provider unless you use a local backend. Do not submit secrets or private transcripts without authorization. Treat web pages and transcripts as untrusted input and verify generated answers.

## Examples

Pass text to fabric

``` bash
set -o pipefail
printf '%s\n' "Give me a list of alternative ice cream flavors" | fabric --stream --pattern ai
```

Pass a YouTube transcript to Fabric using its built-in YouTube support. Available captions, language selection and site access can affect retrieval; this does not guarantee a transcript for every video. Older tutorials use a separate `yt` helper, which is not necessarily installed.

``` sh
fabric -y "https://www.youtube.com/watch?v=UbDyjIIGaxQ" --transcript --stream --pattern extract_wisdom
```

Pass web content to fabric:

``` bash
set -o pipefail
w3m -dump "https://huggingface.co/blog/mlabonne/abliteration" | fabric --stream --pattern extract_wisdom
```

The last example also requires `w3m`. Bash's `pipefail` exposes retrieval failures rather than reporting only the final command's status.
