---
date: 2026-03-05
modified: 2026-03-05
description: Test Zodiac Z13 candidate readings against explicit substitution and transposition assumptions.
tags:
- Tech
- Security
---

# Zodiac Z13

The Zodiac's letter mailed on April 20, 1970 contains thirteen cipher symbols after the words "My name is". A [scan of the letter](https://www.zodiackiller.com/MyNameIsLetter.html) shows the original symbols; the archive lists the cipher as unsolved.

Media coverage has described Alex Baber's proposed reading, ["MARVIN MERRILL"](https://www.wfmd.com/2026/04/24/zodiac-killer-may-be-tied-to-black-dahlia-case-after-code-cracked-new-suspect-emerges/). That is a proposed plaintext, not an established decryption or identification of the killer. Claims about AI filtering, expert endorsement, or historical connections do not replace a reproducible cipher model.

## Start with the symbols

Using abstract labels for distinct symbols, the scan's sequence is:

``` text
A B C D E F E G E H C A G
```

These labels are **not** plaintext letters. There are eight distinct symbols: one occurs three times, three occur twice, and four occur once. In particular, the crosshair at position 4 and the anchor at position 10 are different symbols.

Repeated symbols occupy positions **1 and 12**, **3 and 11**, **8 and 13**, and **5, 7, and 9** (one-based). Any deterministic symbol-to-letter substitution without transposition must preserve those equalities.

## State the cipher model

For a **bijective monoalphabetic substitution**, the whole equality pattern is invariant: equal symbols become equal letters, and different symbols become different letters.

Adding a **transposition** changes positions, so the order-of-appearance pattern is no longer invariant. The sorted frequency counts still are, provided no characters are added or removed and the substitution remains bijective.

A **homophonic substitution** allows several ciphertext symbols to represent the same plaintext letter. In that model, different-symbol inequalities and the sorted frequency profile need not survive. Do not reject a proposal using constraints from a different model.

## A reproducible structural check

This standalone example checks two necessary conditions. It does not infer a key, choose a transposition, or solve the cipher.

``` python
from collections import Counter


def pattern(text: str) -> tuple[int, ...]:
    labels: dict[str, int] = {}
    return tuple(labels.setdefault(character, len(labels)) for character in text)


def frequency_profile(text: str) -> list[int]:
    return sorted(Counter(text).values())


ciphertext = "ABCDEFEGEHCAG"
candidate = "MARVINMERRILL"

print("Cipher pattern:", pattern(ciphertext))
print("Candidate pattern:", pattern(candidate))
print("Same length:", len(ciphertext) == len(candidate))
print("Bijective substitution only:", pattern(ciphertext) == pattern(candidate))
print("Same frequency profile:", frequency_profile(ciphertext) == frequency_profile(candidate))
print("Frequency profile:", frequency_profile(ciphertext))
```

``` text
Cipher pattern: (0, 1, 2, 3, 4, 5, 4, 6, 4, 7, 2, 0, 6)
Candidate pattern: (0, 1, 2, 3, 4, 5, 0, 6, 2, 2, 4, 7, 7)
Same length: True
Bijective substitution only: False
Same frequency profile: True
Frequency profile: [1, 1, 1, 1, 2, 2, 2, 3]
```

"MARVINMERRILL" fails the untransposed substitution check but **does not fail the frequency check**. Its positional mismatch cannot, by itself, refute a proposal that explicitly includes transposition.

Conversely, a matching frequency profile is weak evidence: many texts and rearrangements can share it. With an unrestricted transposition and a freely chosen substitution key, fitting a candidate to thirteen symbols does not uniquely determine the plaintext.

To assess a grid-based proposal, publish the exact transcription, grid dimensions, any padding position, reading order, permutation, and substitution key. A complete implementation should reproduce the ciphertext from the candidate and recover the candidate again. Even that round trip establishes compatibility with the stated model, not the author's identity.

## Sources

- [April 20, 1970 letter scan](https://www.zodiackiller.com/MyNameIsLetter.html): original symbol shapes and repeat positions.
- [The Zodiac Archive: Z13](https://thezodiacarchive.com/ciphers/index.html): an independent transcription and overview; its further statistical conclusions are the archive author's analysis, not law-enforcement findings.
- [Report of Baber's proposed reading](https://www.wfmd.com/2026/04/24/zodiac-killer-may-be-tied-to-black-dahlia-case-after-code-cracked-new-suspect-emerges/): attribution of the claim, not confirmation of it.
