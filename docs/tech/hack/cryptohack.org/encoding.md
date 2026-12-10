---
date: 2023-12-22
modified: 2023-12-22
description: Decode CryptoHack's five encoding formats and handle the JSON challenge protocol.
tags:
- Tech
- Security
---

# Encoding

The [Encoding Challenge](https://cryptohack.org/challenges/general/) serves JSON challenges on `socket.cryptohack.org:13377`. Each answer must contain decoded text, not a Python representation of a `bytes` object.

## Server

This is the supplied challenge source, with a placeholder flag. Its `utils.listener` is CryptoHack's server framework, not an arbitrary package named `utils`; it also expects `/usr/share/dict/words`. The client connects to the hosted challenge and does not need either.

``` python
#!/usr/bin/env python3

from Crypto.Util.number import bytes_to_long, long_to_bytes
from utils import listener
import base64
import codecs
import random

FLAG = "crypto{????????????????????}"
ENCODINGS = [
    "base64",
    "hex",
    "rot13",
    "bigint",
    "utf-8",
]
with open('/usr/share/dict/words') as f:
    WORDS = [line.strip().replace("'", "") for line in f.readlines()]


class Challenge():
    def __init__(self):
        self.challenge_words = ""
        self.stage = 0

    def create_level(self):
        self.stage += 1
        self.challenge_words = "_".join(random.choices(WORDS, k=3))
        encoding = random.choice(ENCODINGS)

        if encoding == "base64":
            encoded = base64.b64encode(self.challenge_words.encode()).decode() # wow so encode
        elif encoding == "hex":
            encoded = self.challenge_words.encode().hex()
        elif encoding == "rot13":
            encoded = codecs.encode(self.challenge_words, 'rot_13')
        elif encoding == "bigint":
            encoded = hex(bytes_to_long(self.challenge_words.encode()))
        elif encoding == "utf-8":
            encoded = [ord(b) for b in self.challenge_words]

        return {"type": encoding, "encoded": encoded}

    #
    # This challenge function is called on your input, which must be JSON
    # encoded
    #
    def challenge(self, your_input):
        if self.stage == 0:
            return self.create_level()
        elif self.stage == 100:
            self.exit = True
            return {"flag": FLAG}

        if self.challenge_words == your_input["decoded"]:
            return self.create_level()

        return {"error": "Decoding fail"}


listener.start_server(port=13377)
```

## Client

Run the TCP client in Linux or WSL with `python -m pip install pwntools`. The reader skips plaintext banners but lets malformed JSON and connection errors surface.

``` python
import base64
import codecs
import json

from pwn import remote


def receive_json(connection):
    while True:
        line = connection.recvline(timeout=10)
        if not line:
            raise TimeoutError("No JSON response before timeout or connection closure")
        if line.lstrip().startswith(b"{"):
            return json.loads(line)


def decode_message(encoding, encoded):
    if encoding == "base64":
        return base64.b64decode(encoded, validate=True).decode("utf-8")
    if encoding == "hex":
        return bytes.fromhex(encoded).decode("utf-8")
    if encoding == "rot13":
        return codecs.decode(encoded, "rot_13")
    if encoding == "bigint":
        number = int(encoded, 16)
        return number.to_bytes(max(1, (number.bit_length() + 7) // 8), "big").decode("utf-8")
    if encoding == "utf-8":
        return "".join(chr(code_point) for code_point in encoded)
    raise ValueError(f"Unknown encoding: {encoding}")


def main():
    with remote("socket.cryptohack.org", 13377, timeout=10) as connection:
        while True:
            response = receive_json(connection)
            if "error" in response:
                raise RuntimeError(response["error"])
            if "flag" in response:
                print(response["flag"])
                return
            decoded = decode_message(response["type"], response["encoded"])
            connection.sendline(json.dumps({"decoded": decoded}).encode())


if __name__ == "__main__":
    main()
```

The `utf-8` challenge contains Unicode code points rather than raw UTF-8 bytes. Integer decoding uses whole bytes even when the hexadecimal representation has an odd number of digits; leading zero bytes cannot be recovered from an integer alone.

The supplied server returns the flag when `stage == 100`, before checking the final submitted answer. That is a detail of this reference implementation, not a reason to stop reading after a fixed number of responses.