---
date: 2025-11-04
modified: 2025-11-04
description: Exact digit-reversal identities, repeating decimals, and repunit patterns
tags:
- Tech
- Art
---

# Numbers

Patterns in positional notation, with exact formulas alongside the approximations.

## Ascending and descending digits

For an integer base `b >= 2`, let `A` be the integer whose base-b digits are `1, 2, ..., b-1`, and `D` the integer with those digits reversed. In base 16, these are `0x123456789ABCDEF` and `0xFEDCBA987654321`.

| Pattern | Formula | Explanation |
| --- | --- | --- |
| "Swap-tail" product (base 10) | `123456789 × 8 = 987654312` | The result is descending digits with the final two swapped. |
| Base-b reverse trick (exact) | `A × (b − 2) + (b − 1) = D` | Works for every integer base `b >= 2`, not just bases 6 through 16. |
| Ascending integer (closed form) | `A = (b^b − b^2 + b − 1) / (b − 1)^2` | Obtained by summing the digit values times their positional weights. |
| Ratio close to an integer | `D/A = (b − 2) + (b − 1)^3 / (b^b − b^2 + b − 1)` | The fractional tail is also exactly `(b − 1)/A`. As `b` grows, it decreases roughly like `1/b^(b−3)`. |
| Handy approximation | `D/A ≈ (b − 2) + (b − 1)^3 / b^b` | Replacing the denominator with `b^b` underestimates the ratio; the approximation improves as the base grows. |
| Decimal special case | `987654321 / 123456789 = 8 + 729 / 9,999,999,909` | The fractional tail is about `7.29 × 10^−8`. |
| Hex special case | `0xFEDCBA987654321 / 0x123456789ABCDEF = 14 + 1/5465701947765793` | The exact remainder after subtracting `14 × A` is `15`. The ratio rounds to `14.0` in IEEE 754 binary64; exact integer/rational arithmetic retains the tail. |
| Exact integer "fix" | `(D − 1) / (A + 1) = b − 2` | In decimal, `(987654321 − 1) / (123456789 + 1) = 8`. |
| Tail differences (base 10) | `987654321 − 123456789×8 = 9`; `98765432 − 12345678×8 = 8` | The truncated eight-digit example is off by **8**, not 9; its target is the descending digits 9 through 2. |

## Repeating decimals

Parentheses below mark a repeating block: `0.(123456790)` means `0.123456790123456790...`.

| Pattern | Formula | Explanation |
| --- | --- | --- |
| Missing-digit fractions | `0.(123456790) = 10/81`; `0.(987654320) = 80/81` | The first block omits **8**; the second omits **1**. Both include a trailing zero. |
| Geometric-series derivative | `∑_{k>=1} kx^k = x/(1−x)^2`, for \|x\| < 1 | Substituting `x = 1/10` gives `0.1 + 0.02 + 0.003 + ... = 10/81`. Carries produce the repeating `123456790` block. |

## Repeated digits

| Pattern | Formula | Explanation |
| --- | --- | --- |
| Classic calculator trick | `12345679 × (9×d) = ddddddddd`, for `d = 1...9` | Since `12345679 × 9 = 111111111`, multiplying by `d` produces nine copies of that digit. |
| Palindromic square | `(111...1)^2 = 123...(n)...321`, for `1 <= n <= 9` | With `n` ones, the peak digit is `n`: `1111² = 1234321`. Ten or more ones introduce carries; for example, `1111111111² = 1234567900987654321`. |
