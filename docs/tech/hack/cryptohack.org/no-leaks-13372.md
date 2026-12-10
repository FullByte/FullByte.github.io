---
date: 2023-12-22
modified: 2023-12-22
description: Recover the CryptoHack No Leaks flag by observing which ciphertext byte never appears.
tags:
- Tech
- Security
---

# No Leaks 13370

The [No Leaks](https://cryptohack.org/challenges/misc/) challenge listens on `socket.cryptohack.org:13370`, not `13372`. The old page filename is retained for existing links.

## Why rejection leaks information

A fresh, uniformly random one-time pad normally hides the plaintext. This server rejects an entire sample whenever any ciphertext byte equals the corresponding flag byte. In accepted samples, each position can therefore take only the other **255** byte values. Collect those values: the one that never appears is the plaintext byte.

Historical notes (the original diagram filename is unchanged):

![No Leaks notes](_13372.drawio.svg)

## Client

Run in Linux or WSL with `python -m pip install pwntools`. Requests are `{"msg": "request"}`; successful replies contain Base64 `ciphertext`. `"Leaky ciphertext"` is an expected rejected sample, while other errors must stop the client.

The request limit includes rejected samples. Recovery is probabilistic: reaching the limit with unresolved bytes raises an error, rather than printing a guessed flag.

``` python
import base64
import json

from pwn import remote

MAX_REQUESTS = 5000


def receive_json(connection):
    while True:
        line = connection.recvline(timeout=10)
        if not line:
            raise TimeoutError("No JSON response before timeout or connection closure")
        if line.lstrip().startswith(b"{"):
            return json.loads(line)


def recover_flag(connection, max_requests=MAX_REQUESTS):
    candidates = None
    for _ in range(max_requests):
        connection.sendline(json.dumps({"msg": "request"}).encode())
        response = receive_json(connection)
        if "error" in response:
            if response["error"] == "Leaky ciphertext":
                continue
            raise RuntimeError(response["error"])
        ciphertext = base64.b64decode(response["ciphertext"], validate=True)
        if not ciphertext:
            raise ValueError("Empty ciphertext")
        if candidates is None:
            candidates = [set(range(256)) for _ in ciphertext]
        elif len(ciphertext) != len(candidates):
            raise ValueError("Ciphertext length changed")

        for possible_bytes, byte in zip(candidates, ciphertext):
            possible_bytes.discard(byte)
            if not possible_bytes:
                raise ValueError("Samples contradict the excluded-byte model")
        if all(len(possible_bytes) == 1 for possible_bytes in candidates):
            return bytes(next(iter(possible_bytes)) for possible_bytes in candidates).decode("ascii")
    raise RuntimeError(f"Flag not recovered after {max_requests} requests")


def main():
    with remote("socket.cryptohack.org", 13370, timeout=10) as connection:
        print(recover_flag(connection))


if __name__ == "__main__":
    main()
```

## Server

Supplied challenge source, including its placeholder flag. `utils.listener` belongs to CryptoHack's server framework; the client does not need it. The 20-byte pad limits the ciphertext to at most 20 bytes, so this solver recovers the complete flag only when the flag fits in that pad.

``` python
import base64
import os
from utils import listener

FLAG = "crypto{????????????}"


def xor_flag_with_otp():
    flag_ord = [ord(c) for c in FLAG]
    otp = os.urandom(20)

    xored = bytearray([a ^ b for a, b in zip(flag_ord, otp)])

    # make sure our OTP doesn't leak any bytes from the flag
    for c, p in zip(xored, flag_ord):
        assert c != p

    return xored

class Challenge():
    def __init__(self):
        self.before_input = "No leaks\n"

    def challenge(self, your_input):
        if your_input == {"msg": "request"}:
            try:
                ciphertext = xor_flag_with_otp()
            except AssertionError:
                return {"error": "Leaky ciphertext"}

            ct_b64 = base64.b64encode(ciphertext)
            return {"ciphertext": ct_b64.decode()}
        else:
            self.exit = True
            return {"error": "Please request OTP"}


"""
When you connect, the 'challenge' function will be called on your JSON
input.
"""
listener.start_server(port=13370)

```
