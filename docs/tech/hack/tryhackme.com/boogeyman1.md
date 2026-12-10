---
date: 2023-12-22
modified: 2023-12-22
description: Decode HTTP command output and reconstruct the DNS-exfiltrated KeePass database in Boogeyman 1.
tags:
- Tech
- Security
---

# Boogeyman 1

These notes are from a challenge I did @[tryhackme](https://tryhackme.com) called [Boogeyman 1](https://tryhackme.com/room/boogeyman1).

## Task 4: Network Traffic Analysis

Run these examples in Bash with TShark and Python 3, from the directory containing the room's `capture.pcapng`. They read the capture offline.

### Recover the KeePass password from HTTP

The C2 sends commands through GET requests and returns their output through POST requests. In this capture, command output is a sequence of **decimal UTF-8 byte values** in the POST body.

First extract the relevant POST bodies, keeping their frame numbers. `/27fe2489` is the command-output endpoint in this capture:

``` sh
tshark -r capture.pcapng \
  -Y 'http.request.method == "POST" && http.request.uri contains "/27fe2489"' \
  -T fields -E occurrence=f -e frame.number -e http.file_data > http_posts.tsv
```

TShark's `http.file_data` is a byte-sequence field, so its output is hexadecimal. Decode **that layer first**, then decode the decimal bytes in the body. Save this as `decode_http.py`:

``` python
from pathlib import Path

for line in Path("http_posts.tsv").read_text(encoding="utf-8").splitlines():
    frame, encoded = line.split("\t", 1)
    if not encoded:
        continue
    body = bytes.fromhex(encoded.replace(":", "")).decode("ascii")
    decoded = bytes(int(value) for value in body.split()).decode("utf-8")
    print(f"Frame {frame}:\n{decoded}\n")
```

``` sh
python3 decode_http.py > decoded_posts.txt
grep -i -A 2 'master password' decoded_posts.txt
```

Empty body fields are skipped; malformed hexadecimal, non-decimal body tokens, out-of-range bytes, and invalid UTF-8 stop the script. Keeping frame boundaries avoids mixing HTTP metadata or unrelated numbers into the decoded text.

### Reconstruct the KeePass database from DNS

The attacker hex-encoded `protected_data.kdbx` and sent chunks as A-record queries under `bpakcaging.xyz`. The spelling is intentional. `167.71.211.113` is the exfiltration DNS server in this capture. Extract **queries** to that server, not responses, in capture order:

``` sh
tshark -r capture.pcapng \
  -Y 'dns.flags.response == 0 && dns.qry.type == 1 && ip.dst == 167.71.211.113 && dns.qry.name contains "bpakcaging.xyz"' \
  -T fields -E occurrence=f -e frame.number -e ip.src -e udp.srcport \
  -e dns.id -e dns.qry.name > dns_chunks.tsv
```

Save this as `rebuild_kdbx.py`. Match the complete hex-only subdomain, excluding names such as `cdn` and `files`. Suppress duplicate queries with the same source IP, UDP port, DNS transaction ID, and name; **do not globally deduplicate chunk text**, since identical bytes can legitimately occur at different positions.

``` python
from pathlib import Path
import re

seen = set()
chunks = []
for line in Path("dns_chunks.tsv").read_text(encoding="utf-8").splitlines():
    frame, source, port, transaction, name = line.split("\t")
    match = re.fullmatch(r"([0-9a-fA-F]+)\.bpakcaging\.xyz\.?", name, re.IGNORECASE)
    if match is None:
        continue
    if not source or not port or not transaction:
        raise ValueError(f"Expected an IPv4 UDP DNS query in frame {frame}")
    identity = (source, port, transaction, name.lower().rstrip("."))
    if identity in seen:
        continue
    seen.add(identity)
    chunks.append(match.group(1))

if not chunks:
    raise ValueError("No hexadecimal DNS chunks found")
data = bytes.fromhex("".join(chunks))
if not data.startswith(bytes.fromhex("03d9a29a67fb4bb5")):
    raise ValueError("Missing KDBX signature; check chunk selection and order")
Path("pwd.kdbx").write_bytes(data)
print(f"Recovered {len(data)} bytes from {len(chunks)} chunks")
```

``` sh
python3 rebuild_kdbx.py
```

This assumes the capture contains one exfiltration stream in file order, using IPv4 and UDP. If retransmissions change transaction IDs or ports, inspect their frames before removing them. The [KDBX signature](https://keepass.info/help/kb/kdbx.html) identifies the format but does not prove the file is complete: open `pwd.kdbx` in KeePass with the recovered master password to check the database.
