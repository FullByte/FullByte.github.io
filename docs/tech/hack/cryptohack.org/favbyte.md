---
date: 2023-12-22
modified: 2023-12-22
description: Recover a single-byte XOR key by testing all 256 possible values.
tags:
- Tech
- Security
---

# Favourite byte

In CryptoHack's [Favourite byte](https://cryptohack.org/challenges/general/) challenge, every ciphertext byte was XORed with the same byte. Test all values from `0` to `255`, including zero.

``` python
ciphertext = bytes.fromhex("73626960647f6b206821204f21254f7d694f7624662065622127234f726927756d")


def recover_flag(ciphertext: bytes) -> tuple[int, str]:
    for key in range(256):
        plaintext = bytes(byte ^ key for byte in ciphertext)
        if plaintext.startswith(b"crypto{") and plaintext.endswith(b"}"):
            return key, plaintext.decode("ascii")
    raise ValueError("No single-byte key produced a flag")


key, flag = recover_flag(ciphertext)
print(f"Key: {key:#04x}")
print(flag)
```

``` text
Key: 0x10
crypto{0x10_15_my_f4v0ur173_by7e}
```
