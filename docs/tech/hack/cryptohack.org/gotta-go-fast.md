---
date: 2023-12-22
modified: 2023-12-22
description: Recover a CryptoHack flag encrypted with a SHA-256 key derived from the current second.
tags:
- Tech
- Security
---

# Gotta Go Fast

The [Gotta Go Fast](https://cryptohack.org/challenges/misc/) server on port `13372` hashes the current Unix timestamp to generate its XOR key. The timestamp is converted to minimal big-endian bytes, **not** its decimal string representation. A timestamp is predictable even though SHA-256 itself is not broken.

## Client

Run in Linux or WSL with `python -m pip install pwntools`. Send one request and search the seconds spanning it, with five seconds of clock-skew allowance on either side. If the clocks differ by more, adjust the window explicitly; the client fails rather than retrying forever.

``` python
import hashlib
import json
import time

from pwn import remote


def receive_json(connection):
    while True:
        line = connection.recvline(timeout=10)
        if not line:
            raise TimeoutError("No JSON response before timeout or connection closure")
        if line.lstrip().startswith(b"{"):
            return json.loads(line)


def recover_flag(ciphertext: bytes, earliest: int, latest: int) -> str:
    if not ciphertext or len(ciphertext) > 32:
        raise ValueError("Expected 1 to 32 ciphertext bytes")
    for timestamp in range(earliest, latest + 1):
        timestamp_bytes = timestamp.to_bytes(max(1, (timestamp.bit_length() + 7) // 8), "big")
        key = hashlib.sha256(timestamp_bytes).digest()
        plaintext = bytes(byte ^ key_byte for byte, key_byte in zip(ciphertext, key))
        if plaintext.startswith(b"crypto{") and plaintext.endswith(b"}"):
            return plaintext.decode("ascii")
    raise ValueError("No flag found in the timestamp window")


def main():
    with remote("socket.cryptohack.org", 13372, timeout=10) as connection:
        earliest = int(time.time()) - 5
        connection.sendline(json.dumps({"option": "get_flag"}).encode())
        response = receive_json(connection)
        latest = int(time.time()) + 5
        if "error" in response:
            raise RuntimeError(response["error"])
        ciphertext = bytes.fromhex(response["encrypted_flag"])
        print(recover_flag(ciphertext, earliest, latest))


if __name__ == "__main__":
    main()
```

## Server

Supplied challenge source; the placeholder flag is not the hosted flag. Running this server locally requires PyCryptodome and CryptoHack's `utils.listener` framework.

``` python
#!/usr/bin/env python3

import time
from Crypto.Util.number import long_to_bytes
import hashlib
from utils import listener

FLAG = b'crypto{????????????????????}'


def generate_key():
    current_time = int(time.time())
    key = long_to_bytes(current_time)
    return hashlib.sha256(key).digest()


def encrypt(b):
    key = generate_key()
    assert len(b) <= len(key), "Data package too large to encrypt"
    ciphertext = b''
    for i in range(len(b)):
        ciphertext += bytes([b[i] ^ key[i]])
    return ciphertext.hex()


class Challenge():
    def __init__(self):
        self.before_input = "Gotta go fast!\n"

    def challenge(self, your_input):
        if not 'option' in your_input:
            return {"error": "You must send an option to this server"}

        elif your_input['option'] == 'get_flag':
            return {"encrypted_flag": encrypt(FLAG)}

        elif your_input['option'] == 'encrypt_data':
            input_data = bytes.fromhex(your_input['input_data'])
            return {"encrypted_data": encrypt(input_data)}

        else:
            return {"error": "Invalid option"}


"""
When you connect, the 'challenge' function will be called on your JSON
input.
"""
listener.start_server(port=13372)
```
