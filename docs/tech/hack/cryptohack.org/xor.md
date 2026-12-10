---
date: 2023-12-22
modified: 2023-12-22
description: Work through CryptoHack XOR identities, key recovery, and repeating-key decryption.
tags:
- Tech
- Security
---

# XOR

Notes from CryptoHack's [General challenges](https://cryptohack.org/challenges/general/).

## XOR starter

XOR each character of `"label"` with the integer `13`, then join the resulting characters and wrap them in the flag format.

``` python
text = "label"

number1= []
for c in text:
  number1.append(int.from_bytes(c.encode(), 'big')) 
print(number1)

number2 = 13

solution1 = []
for element in number1:
    solution1.append(element ^ number2)
print(solution1)

solution2 = []
for element in solution1:
    solution2.append(chr(element))
print(solution2)
print("crypto{" + "".join(solution2) + "}")
```

Output: `crypto{aloha}`.

## XOR Properties

XOR is commutative and associative, `a ^ a = 0`, and `a ^ 0 = a`. Applying the same mask twice cancels it.

Here `key2x` is `KEY2 XOR KEY1`, `KEY3x` is `KEY2 XOR KEY3`, and `FLAGx` is `FLAG XOR KEY1 XOR KEY3 XOR KEY2`. The final expression cancels all three keys.

This example uses pwntools (`python -m pip install pwntools` in Linux or WSL). Its `xor` helper repeats shorter operands cyclically; these four supplied values have equal lengths.

``` python
from pwn import xor

KEY1 = "a6c8b6733c9b22de7bc0253266a3867df55acde8635e19c73313"
key2x = "37dcb292030faa90d07eec17e3b1c6d8daf94c35d4c9191a5e1e"
KEY3x = "c1545756687e7573db23aa1c3452a098b71a7fbf0fddddde5fc1"
FLAGx = "04ee9855208a2cd59091d04767ae47963170d1660df7f56f5faf"

KEY2 = (xor(bytes.fromhex(KEY1), bytes.fromhex(key2x))) # XOR for KEY2
KEY3 = (xor(KEY2, bytes.fromhex(KEY3x))) # XOR for KEY3
FLAG = (xor(bytes.fromhex(KEY1), KEY2, KEY3, bytes.fromhex(FLAGx))) # XOR for FLAG

print(FLAG)
```

Output: `b'crypto{x0r_i5_ass0c1at1v3}'`.

## XOR you don't

The ciphertext uses a repeating key. XORing its first seven bytes with the known prefix `crypto{` reveals **seven key bytes**, `myXORke`. The eighth byte is not determined by that prefix: try the plausible eight-byte key `myXORkey` and check the complete plaintext.

``` python
from pwn import xor

ciphertext = bytes.fromhex("0e0b213f26041e480b26217f27342e175d0e070a3c5b103e2526217f27342e175d0e077e263451150104")
prefix = b"crypto{"
print(xor(ciphertext[:len(prefix)], prefix).decode("ascii"))

key = b"myXORkey"
flag = xor(ciphertext, key)
print(flag.decode("ascii"))

```

``` text
myXORke
crypto{1f_y0u_Kn0w_En0uGH_y0u_Kn0w_1t_4ll}
```