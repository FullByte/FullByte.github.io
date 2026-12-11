---
date: 2023-12-22
modified: 2025-07-28
description: Yet another not complete list of random codes.
tags:
- Tech
- Standards
---

# Codes

Yet another not complete list of random codes.

## QR-Code

A QR code (Quick Response code) is a type of two-dimensional barcode (matrix barcode) invented in 1994 by Denso Wave, a Japanese company. Unlike traditional 1D barcodes, QR codes encode data both horizontally and vertically, enabling much higher data capacity and fast scanning. 

QR codes use Reed-Solomon error correction over the finite field GF(256). Masking helps scanners distinguish modules by reversibly XORing selected data and error-correction modules with a mask; it does not rearrange the encoded data. The design and function of QR codes are defined by ISO/IEC 18004.

QR codes support multiple encoding modes for efficient data storage:

- Numeric mode: Only digits (0-9). Most efficient.
- Alphanumeric mode: Digits, uppercase English letters, and a few symbols (space, $, %, *, +, -, ., /, :).
- Byte mode: Binary data (8-bit bytes, e.g., UTF-8 text).
- Kanji mode: Characters from specific Shift-JIS ranges, not arbitrary Japanese text.

Extended Channel Interpretation (ECI) supplies interpretation metadata, such as a character-set designation; it is not another payload encoding mode. UTF-8 text may require an ECI designator for unambiguous decoding. A character can occupy multiple bytes, and ECI or other extra headers reduce the available payload capacity.

QR codes can restore lost or corrupted data via Reed-Solomon codes. There are four levels:

- L (Low): ~7% of codewords can be restored.
- M (Medium): ~15% restored.
- Q (Quartile): ~25% restored.
- H (High): ~30% restored.

These approximate percentages refer to codewords, not a guaranteed percentage of image area that can be covered by a logo. Damage to finder patterns or other structural elements can prevent scanning even when the payload has sufficient error correction.

QR codes have 40 versions: Version 1 is a 21x21 matrix. Each increment in version adds 4 modules per side. Version 40 is a 177x177 matrix.

These dimensions exclude the quiet zone: leave at least four modules of clear margin on every side.

Data capacity depends on version, error correction level, and encoding mode.
For example, Version 40, Low ECC can encode up to:

- Numeric: 7,089 characters
- Alphanumeric: 4,296 characters
- Byte: 2,953 bytes
- Kanji: 1,817 characters

??? info "QR Code data capacity"

    | Version | Size       | Error Correction | Numeric | Alphanumeric | Byte |
    |---------|------------|------------------|---------|--------------|------|
    | 1       | 21 x 21    | LOW              | 41      | 25           | 17   |
    |         |            | MEDIUM           | 34      | 20           | 14   |
    |         |            | QUARTILE         | 27      | 16           | 11   |
    |         |            | HIGH             | 17      | 10           | 7    |
    | 2       | 25 x 25    | LOW              | 77      | 47           | 32   |
    |         |            | MEDIUM           | 63      | 38           | 26   |
    |         |            | QUARTILE         | 48      | 29           | 20   |
    |         |            | HIGH             | 34      | 20           | 14   |
    | 3       | 29 x 29    | LOW              | 127     | 77           | 53   |
    |         |            | MEDIUM           | 101     | 61           | 42   |
    |         |            | QUARTILE         | 77      | 47           | 32   |
    |         |            | HIGH             | 58      | 35           | 24   |
    | 4       | 33 x 33    | LOW              | 187     | 114          | 78   |
    |         |            | MEDIUM           | 149     | 90           | 62   |
    |         |            | QUARTILE         | 111     | 67           | 46   |
    |         |            | HIGH             | 82      | 50           | 34   |
    | 5       | 37 x 37    | LOW              | 255     | 154          | 106  |
    |         |            | MEDIUM           | 202     | 122          | 84   |
    |         |            | QUARTILE         | 144     | 87           | 60   |
    |         |            | HIGH             | 106     | 64           | 44   |
    | 6       | 41 x 41    | LOW              | 322     | 195          | 134  |
    |         |            | MEDIUM           | 255     | 154          | 106  |
    |         |            | QUARTILE         | 178     | 108          | 74   |
    |         |            | HIGH             | 139     | 84           | 58   |
    | 7       | 45 x 45    | LOW              | 370     | 224          | 154  |
    |         |            | MEDIUM           | 293     | 178          | 122  |
    |         |            | QUARTILE         | 207     | 125          | 86   |
    |         |            | HIGH             | 154     | 93           | 64   |
    | 8       | 49 x 49    | LOW              | 461     | 279          | 192  |
    |         |            | MEDIUM           | 365     | 221          | 152  |
    |         |            | QUARTILE         | 259     | 157          | 108  |
    |         |            | HIGH             | 202     | 122          | 84   |
    | 9       | 53 x 53    | LOW              | 552     | 335          | 230  |
    |         |            | MEDIUM           | 432     | 262          | 180  |
    |         |            | QUARTILE         | 312     | 189          | 130  |
    |         |            | HIGH             | 235     | 143          | 98   |
    | 10      | 57 x 57    | LOW              | 652     | 395          | 271  |
    |         |            | MEDIUM           | 513     | 311          | 213  |
    |         |            | QUARTILE         | 364     | 221          | 151  |
    |         |            | HIGH             | 288     | 174          | 119  |
    | 11      | 61 x 61    | LOW              | 772     | 468          | 321  |
    |         |            | MEDIUM           | 604     | 366          | 251  |
    |         |            | QUARTILE         | 427     | 259          | 177  |
    |         |            | HIGH             | 331     | 200          | 137  |
    | 12      | 65 x 65    | LOW              | 883     | 535          | 367  |
    |         |            | MEDIUM           | 691     | 419          | 287  |
    |         |            | QUARTILE         | 489     | 296          | 203  |
    |         |            | HIGH             | 374     | 227          | 155  |
    | 13      | 69 x 69    | LOW              | 1022    | 619          | 425  |
    |         |            | MEDIUM           | 796     | 483          | 331  |
    |         |            | QUARTILE         | 580     | 352          | 241  |
    |         |            | HIGH             | 427     | 259          | 177  |
    | 14      | 73 x 73    | LOW              | 1101    | 667          | 458  |
    |         |            | MEDIUM           | 871     | 528          | 362  |
    |         |            | QUARTILE         | 621     | 376          | 258  |
    |         |            | HIGH             | 468     | 283          | 194  |
    | 15      | 77 x 77    | LOW              | 1250    | 758          | 520  |
    |         |            | MEDIUM           | 991     | 600          | 412  |
    |         |            | QUARTILE         | 703     | 426          | 292  |
    |         |            | HIGH             | 530     | 321          | 220  |
    | 16      | 81 x 81    | LOW              | 1408    | 854          | 586  |
    |         |            | MEDIUM           | 1082    | 656          | 450  |
    |         |            | QUARTILE         | 775     | 470          | 322  |
    |         |            | HIGH             | 602     | 365          | 250  |
    | 17      | 85 x 85    | LOW              | 1548    | 938          | 644  |
    |         |            | MEDIUM           | 1212    | 734          | 504  |
    |         |            | QUARTILE         | 876     | 531          | 364  |
    |         |            | HIGH             | 674     | 408          | 280  |
    | 18      | 89 x 89    | LOW              | 1725    | 1046         | 718  |
    |         |            | MEDIUM           | 1346    | 816          | 560  |
    |         |            | QUARTILE         | 948     | 574          | 394  |
    |         |            | HIGH             | 746     | 452          | 310  |
    | 19      | 93 x 93    | LOW              | 1903    | 1153         | 792  |
    |         |            | MEDIUM           | 1500    | 909          | 624  |
    |         |            | QUARTILE         | 1063    | 644          | 442  |
    |         |            | HIGH             | 813     | 493          | 338  |
    | 20      | 97 x 97    | LOW              | 2061    | 1249         | 858  |
    |         |            | MEDIUM           | 1600    | 970          | 666  |
    |         |            | QUARTILE         | 1159    | 702          | 482  |
    |         |            | HIGH             | 919     | 557          | 382  |
    | 21      | 101 x 101  | LOW              | 2232    | 1352         | 929  |
    |         |            | MEDIUM           | 1708    | 1035         | 711  |
    |         |            | QUARTILE         | 1224    | 742          | 509  |
    |         |            | HIGH             | 969     | 587          | 403  |
    | 22      | 105 x 105  | LOW              | 2409    | 1460         | 1003 |
    |         |            | MEDIUM           | 1872    | 1134         | 779  |
    |         |            | QUARTILE         | 1358    | 823          | 565  |
    |         |            | HIGH             | 1056    | 640          | 439  |
    | 23      | 109 x 109  | LOW              | 2620    | 1588         | 1091 |
    |         |            | MEDIUM           | 2059    | 1248         | 857  |
    |         |            | QUARTILE         | 1468    | 890          | 611  |
    |         |            | HIGH             | 1108    | 672          | 461  |
    | 24      | 113 x 113  | LOW              | 2812    | 1704         | 1171 |
    |         |            | MEDIUM           | 2188    | 1326         | 911  |
    |         |            | QUARTILE         | 1588    | 963          | 661  |
    |         |            | HIGH             | 1228    | 744          | 511  |
    | 25      | 117 x 117  | LOW              | 3057    | 1853         | 1273 |
    |         |            | MEDIUM           | 2395    | 1451         | 997  |
    |         |            | QUARTILE         | 1718    | 1041         | 715  |
    |         |            | HIGH             | 1286    | 779          | 535  |
    | 26      | 121 x 121  | LOW              | 3283    | 1990         | 1367 |
    |         |            | MEDIUM           | 2544    | 1542         | 1059 |
    |         |            | QUARTILE         | 1804    | 1094         | 751  |
    |         |            | HIGH             | 1425    | 864          | 593  |
    | 27      | 125 x 125  | LOW              | 3517    | 2132         | 1465 |
    |         |            | MEDIUM           | 2701    | 1637         | 1125 |
    |         |            | QUARTILE         | 1933    | 1172         | 805  |
    |         |            | HIGH             | 1501    | 910          | 625  |
    | 28      | 129 x 129  | LOW              | 3669    | 2223         | 1528 |
    |         |            | MEDIUM           | 2857    | 1732         | 1190 |
    |         |            | QUARTILE         | 2085    | 1263         | 868  |
    |         |            | HIGH             | 1581    | 958          | 658  |
    | 29      | 133 x 133  | LOW              | 3909    | 2369         | 1628 |
    |         |            | MEDIUM           | 3035    | 1839         | 1264 |
    |         |            | QUARTILE         | 2181    | 1322         | 908  |
    |         |            | HIGH             | 1677    | 1016         | 698  |
    | 30      | 137 x 137  | LOW              | 4158    | 2520         | 1732 |
    |         |            | MEDIUM           | 3289    | 1994         | 1370 |
    |         |            | QUARTILE         | 2358    | 1429         | 982  |
    |         |            | HIGH             | 1782    | 1080         | 742  |
    | 31      | 141 x 141  | LOW              | 4417    | 2677         | 1840 |
    |         |            | MEDIUM           | 3486    | 2113         | 1452 |
    |         |            | QUARTILE         | 2473    | 1499         | 1030 |
    |         |            | HIGH             | 1897    | 1150         | 790  |
    | 32      | 145 x 145  | LOW              | 4686    | 2840         | 1952 |
    |         |            | MEDIUM           | 3693    | 2238         | 1538 |
    |         |            | QUARTILE         | 2670    | 1618         | 1112 |
    |         |            | HIGH             | 2022    | 1226         | 842  |
    | 33      | 149 x 149  | LOW              | 4965    | 3009         | 2068 |
    |         |            | MEDIUM           | 3909    | 2369         | 1628 |
    |         |            | QUARTILE         | 2805    | 1700         | 1168 |
    |         |            | HIGH             | 2157    | 1307         | 898  |
    | 34      | 153 x 153  | LOW              | 5253    | 3183         | 2188 |
    |         |            | MEDIUM           | 4134    | 2506         | 1722 |
    |         |            | QUARTILE         | 2949    | 1787         | 1228 |
    |         |            | HIGH             | 2301    | 1394         | 958  |
    | 35      | 157 x 157  | LOW              | 5529    | 3351         | 2303 |
    |         |            | MEDIUM           | 4343    | 2632         | 1809 |
    |         |            | QUARTILE         | 3081    | 1867         | 1283 |
    |         |            | HIGH             | 2361    | 1431         | 983  |
    | 36      | 161 x 161  | LOW              | 5836    | 3537         | 2431 |
    |         |            | MEDIUM           | 4588    | 2780         | 1911 |
    |         |            | QUARTILE         | 3244    | 1966         | 1351 |
    |         |            | HIGH             | 2524    | 1530         | 1051 |
    | 37      | 165 x 165  | LOW              | 6153    | 3729         | 2563 |
    |         |            | MEDIUM           | 4775    | 2894         | 1989 |
    |         |            | QUARTILE         | 3417    | 2071         | 1423 |
    |         |            | HIGH             | 2625    | 1591         | 1093 |
    | 38      | 169 x 169  | LOW              | 6479    | 3927         | 2699 |
    |         |            | MEDIUM           | 5039    | 3054         | 2099 |
    |         |            | QUARTILE         | 3599    | 2181         | 1499 |
    |         |            | HIGH             | 2735    | 1658         | 1139 |
    | 39      | 173 x 173  | LOW              | 6743    | 4087         | 2809 |
    |         |            | MEDIUM           | 5313    | 3220         | 2213 |
    |         |            | QUARTILE         | 3791    | 2298         | 1579 |
    |         |            | HIGH             | 2927    | 1774         | 1219 |
    | 40      | 177 x 177  | LOW              | 7089    | 4296         | 2953 |
    |         |            | MEDIUM           | 5596    | 3391         | 2331 |
    |         |            | QUARTILE         | 3993    | 2420         | 1663 |
    |         |            | HIGH             | 3057    | 1852         | 1273 |

The table gives maximum single-segment payloads without extra ECI or structured-append headers. Sources: Denso Wave's [versions and capacity tables](https://www.qrcode.com/en/about/version.html) and [error correction explanation](https://www.qrcode.com/en/about/error_correction.html).

## GTIN

GTIN is the umbrella term for globally standardized product identifiers used to uniquely identify trade items. There are different types based on length:

- GTIN-13 (13 digits) → commonly encoded in an EAN-13 barcode
- GTIN-12 (12 digits) → commonly encoded in a UPC-A barcode
- GTIN-14 (14 digits) → used for packaging levels or logistics
- GTIN-8 (8 digits) → for small products

GTIN identifies the item; EAN-13 and UPC-A name barcode symbologies. These terms are not interchangeable, and EAN-13 remains a valid barcode name.

UPC-E encodes certain zero-suppressed GTIN-12 identifiers in a compact symbol, often displayed with eight digits. It is not a GTIN-8; expand it to its GTIN-12 representation before using the validator below.

### GTIN structure

A common GTIN-13 construction is:

`[GS1 Company Prefix] + [Item Reference] + [Check Digit]`

- GS1 Company Prefix: Licensed by GS1 to a company. It includes a GS1 prefix; there is no separate country-of-manufacture field.
- Item Reference: Assigned by the company to identify a specific product.
- Check Digit: A single digit at the end, used to verify that the number was correctly composed or scanned.

Company-prefix and item-reference lengths vary. A GTIN-14 can add an indicator digit for a packaging level before these components; GTIN-8 has a different allocation structure. When a data field requires 14 digits, shorter GTINs can be left-padded with zeros without changing their identity.

The selected prefixes below identify GS1 allocations or special uses, **not where a product was manufactured**. Two-digit entries are abbreviations: `30–37`, for example, means `300–379`. They are not a complete allocation list.

??? info "GTIN Prefixes"

    | Prefix        | Country / Use                      | Prefix       | Country / Use                          |
    |---------------|------------------------------------|--------------|----------------------------------------|
    | 00–13         | See exceptions below (GS1 US)      | 20–29        | Restricted circulation (regional)      |
    | 30–37         | France                             | 380          | Bulgaria                               |
    | 383           | Slovenia                           | 385          | Croatia                                |
    | 387           | Bosnia and Herzegovina             | 400–440      | Germany                                |
    | 45, 49        | Japan                              | 460–469      | Russia                                 |
    | 471           | Taiwan                             | 474          | Estonia                                |
    | 475           | Latvia                             | 476          | Azerbaijan                             |
    | 477           | Lithuania                          | 478          | Uzbekistan                             |
    | 479           | Sri Lanka                          | 480          | Philippines                            |
    | 481           | Belarus                            | 482          | Ukraine                                |
    | 484           | Moldova                            | 485          | Armenia                                |
    | 486           | Georgia                            | 487          | Kazakhstan                             |
    | 489           | Hong Kong                          | 50           | United Kingdom                         |
    | 520–521       | Greece                             | 528          | Lebanon                                |
    | 529           | Cyprus                             | 531          | North Macedonia                        |
    | 535           | Malta                              | 539          | Ireland                                |
    | 54            | Belgium and Luxembourg             | 560          | Portugal                               |
    | 569           | Iceland                            | 57           | Denmark                                |
    | 590           | Poland                             | 594          | Romania                                |
    | 599           | Hungary                            | 600, 601     | South Africa                           |
    | 608           | Bahrain                            | 609          | Mauritius                              |
    | 611           | Morocco                            | 613          | Algeria                                |
    | 616           | Kenya                              | 619          | Tunisia                                |
    | 621           | Syria                              | 622          | Egypt                                  |
    | 624           | Libya                              | 625          | Jordan                                 |
    | 626           | Iran                               | 627          | Kuwait                                 |
    | 628           | Saudi Arabia                       | 629          | United Arab Emirates                   |
    | 64            | Finland                            | 690–699      | China                                  |
    | 70            | Norway                             | 729          | Israel                                 |
    | 73            | Sweden                             | 740          | Guatemala                              |
    | 741           | El Salvador                        | 742          | Honduras                               |
    | 743           | Nicaragua                          | 744          | Costa Rica                             |
    | 745           | Panama                             | 746          | Dominican Republic                     |
    | 750           | Mexico                             | 76           | Switzerland and Liechtenstein          |
    | 770–771       | Colombia                           | 773          | Uruguay                                |
    | 775           | Peru                               | 777          | Bolivia                                |
    | 779           | Argentina                          | 780          | Chile                                  |
    | 784           | Paraguay                           | 786          | Ecuador                                |
    | 789–790       | Brazil                             | 80–83        | Italy                                  |
    | 84            | Spain                              | 850          | Cuba                                   |
    | 858           | Slovakia                           | 859          | Czech Republic                         |
    | 860           | Serbia                             | 867          | North Korea                            |
    | 869           | Turkey                             | 87           | Netherlands                            |
    | 880           | South Korea                        | 885          | Thailand                               |
    | 888           | Singapore                          | 890          | India                                  |
    | 893           | Vietnam                            | 899          | Indonesia                              |
    | 90, 91        | Austria                            | 93           | Australia                              |
    | 94            | New Zealand                        | 955          | Malaysia                               |
    | 958           | Macau                              | 977          | Magazines (ISSN)                       |
    | 978–979       | Books (ISBN)                       | 980          | Refund receipts, voucher codes         |
    | 981–983       | Common Currency Coupons            | 990–999      | Coupon codes                           |

The abbreviated `00–13` range includes exceptions: `020–029` are regional restricted-circulation numbers, `040–049` are company-internal restricted-circulation numbers, and `050–059` are GS1 US prefixes reserved for future use. The all-zero prefix and some longer leading-zero prefixes also have special allocations. GS1 Canada uses `754–755`, not the whole `00–13` range.

Sources: [GS1 prefix allocations](https://www.gs1.org/standards/id-keys/company-prefix), [GTIN barcode choices](https://support.gs1.org/support/solutions/articles/43000734104-which-barcodes-are-used-to-represent-gtins-) and [GS1 US check-digit guidance](https://www.help.gs1us.org/check-digit-calculator).

The GS1 modulo-10 check digit is **not the Luhn algorithm**. Starting at the rightmost digit before the check digit, multiply alternately by 3 and 1, sum the products, then choose the check digit that makes the total a multiple of 10. A valid check digit does not prove that GS1 assigned the identifier or that a product is genuine.

??? info "GTIN code validation"

    One-liner:

    ```py
    is_valid_gtin = lambda g: len(g) in (8, 12, 13, 14) and g.isascii() and g.isdecimal() and (-sum(int(d) * (3 if i % 2 == 0 else 1) for i, d in enumerate(reversed(g[:-1])))) % 10 == int(g[-1])
    ```

    Readable and with example:

    ```py
    def is_valid_gtin(gtin: str) -> bool:
        if len(gtin) not in (8, 12, 13, 14) or not gtin.isascii() or not gtin.isdecimal():
            return False
        digits = list(map(int, gtin))
        total = sum(d * (3 if i % 2 == 0 else 1) for i, d in enumerate(reversed(digits[:-1])))
        check = (10 - total % 10) % 10
        return check == digits[-1]

    # Example
    print(is_valid_gtin("4006381333931"))  # True
    print(is_valid_gtin("1234567890128"))  # True (checksum only)
    print(is_valid_gtin("4006381333932"))  # False
    ```

## Morse code

Morse code is a system for encoding letters, numbers, and symbols using short and long signals, known as "dots" (.) and "dashes" (-). It was invented in the 1830s for the telegraph, and is still used today in aviation, amateur radio, emergency signaling (SOS), and more.

- Each character (letter, digit, punctuation) is represented by a unique sequence of dots and dashes.
- Morse code can be sent using sound, light (flashing), or written symbols.
- International Morse is standardized by the ITU; American Morse is a distinct historical telegraph code.

International timing uses a dot as one unit: a dash is three units, gaps within a character are one unit, gaps between letters are three units, and gaps between words are seven units. SOS is the uninterrupted prosign `...---...`, without normal letter gaps between S, O and S.

Gerke's 1848 revision helped establish Continental Morse, which was modified further before international adoption in 1865. It is not an exact synonym for today's ITU code.

| Feature       | American Morse                         | Gerke/Continental                         | International (ITU)                      |
| ------------- | -------------------------------------- | ---------------------------------------- | ---------------------------------------- |
| Signal types  | Dots and several dash lengths          | Dots and dashes                          | Dots and dashes                          |
| Timing        | Some characters contain internal gaps | Removed long internal gaps               | Fixed dot, dash and spacing ratios       |
| Adoption area | Mainly North American land telegraphy | European telegraph networks              | Worldwide                                |
| Use today     | Historical demonstrations             | Historical predecessor                   | Amateur radio, identification and signals |
| Code patterns | Distinct alphabet and numerals        | Revised before international adoption    | Defined by ITU-R M.1677-1                 |

In the American column, spaces inside backticks are significant internal gaps; `[long dash]` and `[extra-long dash]` are single marks, not several ordinary dashes. Punctuation sent as letter combinations is named explicitly. The table compares American and modern International Morse, rather than incorrectly labeling modern patterns as Gerke's original code.

??? info "Morse Code Table"

    | Char | International Morse | American Morse       | Mnemonic/Notes                    |
    |------|---------------------|----------------------|-----------------------------------|
    | A    | `.-`                | `.-`                 |                                   |
    | B    | `-...`              | `-...`               |                                   |
    | C    | `-.-.`              | `.. .`               | Internal gap (IE)                 |
    | D    | `-..`               | `-..`                |                                   |
    | E    | `.`                 | `.`                  |                                   |
    | F    | `..-.`              | `.-.`                |                                   |
    | G    | `--.`               | `--.`                |                                   |
    | H    | `....`              | `....`               |                                   |
    | I    | `..`                | `..`                 |                                   |
    | J    | `.---`              | `-.-.`               |                                   |
    | K    | `-.-`               | `-.-`                |                                   |
    | L    | `.-..`              | `[long dash]`        | One long mark                     |
    | M    | `--`                | `--`                 |                                   |
    | N    | `-.`                | `-.`                 |                                   |
    | O    | `---`               | `. .`                | Internal gap (EE)                 |
    | P    | `.--.`              | `.....`              |                                   |
    | Q    | `--.-`              | `..-.`               |                                   |
    | R    | `.-.`               | `. ..`               | Internal gap (EI)                 |
    | S    | `...`               | `...`                |                                   |
    | T    | `-`                 | `-`                  |                                   |
    | U    | `..-`               | `..-`                |                                   |
    | V    | `...-`              | `...-`               |                                   |
    | W    | `.--`               | `.--`                |                                   |
    | X    | `-..-`              | `.-..`               |                                   |
    | Y    | `-.--`              | `.. ..`              | Internal gap (II)                 |
    | Z    | `--..`              | `... .`              | Internal gap (SE)                 |
    | 1    | `.----`             | `.--.`               |                                   |
    | 2    | `..---`             | `..-..`              |                                   |
    | 3    | `...--`             | `...-.`              |                                   |
    | 4    | `....-`             | `....-`              |                                   |
    | 5    | `.....`             | `---`                |                                   |
    | 6    | `-....`             | `......`             |                                   |
    | 7    | `--...`             | `--..`               |                                   |
    | 8    | `---..`             | `-....`              |                                   |
    | 9    | `----.`             | `-..-`               |                                   |
    | 0    | `-----`             | `[extra-long dash]`  | One very long mark                |
    | .    | `.-.-.-`            | `..--..`             | Period                            |
    | ,    | `--..--`            | `.-.-`               | Comma                             |
    | ?    | `..--..`            | `-..-.`              | Question mark                     |
    | '    | `.----.`            | QX                   | Apostrophe, American letter pair  |
    | /    | `-..-.`             | UT                   | Slash, American letter pair       |
    | -    | `-....-`            | HX                   | Hyphen, American letter pair      |
    | @    | `.--.-.`            | (none)               | At sign                           |
    | SOS  | `...---...`         | (International prosign) | No gaps between its three groups |

Sources: [ITU-R M.1677-1](https://www.itu.int/rec/R-REC-M.1677/en), [American Morse comparison and historical charts](https://en.wikipedia.org/wiki/American_Morse_code) and [Gerke's revision](https://en.wikipedia.org/wiki/Friedrich_Clemens_Gerke).

## Ten-Code (10-codes)

Ten-Code is a set of numeric radio codes used to represent common phrases in voice communication. These codes were developed in the 1930s and 1940s by law enforcement and public safety officials to make radio communication clearer, shorter, and more standardized.

Meanings vary by agency and jurisdiction. This is a retained, unattributed historical example list, including local letter suffixes such as `10-17A`; it is not a universal APCO standard. A code's meaning is not necessarily a formal radio procedure word. Use the relevant agency's published definitions for actual communications.

??? info "Ten Code Table"

    | Ten-Code  |                     Example meaning                    |
    |:---------:|:------------------------------------------------------:|
    |   10-0    |                      Use Caution                       |
    |   10-1    |            Unable to copy – change location            |
    |   10-3    |                   Stop transmitting                    |
    |   10-4    |                         Roger                          |
    |   10-5    |                         Relay                          |
    |   10-6    |                          Busy                          |
    |   10-7    |             Out of service (commonly used)             |
    |   10-8    |              In service (commonly used)               |
    |   10-9    |                       Say again                        |
    |   10-12   |                        Stand by                        |
    |   10-13   |               Weather report/road report               |
    |   10-15   |                      Disturbance                       |
    |  10-17A   |                         Theft                          |
    |  10-17B   |                       Vandalism                        |
    |  10-17C   |                      Shoplifting                       |
    |   10-18   |                         Urgent                         |
    |   10-19   |                      Return to...                      |
    |   10-20   |                        Location                        |
    |   10-21   |                        Call...                         |
    |   10-22   |                       Disregard                        |
    |   10-23   |                        On scene                        |
    |   10-25   |                  Meet...or contact...                  |
    |   10-26   |              Detaining subject, expedite               |
    |   10-27   |           Drivers License information on...            |
    |   10-28   |             Registration information on...             |
    |   10-29   |                 Check for wanted on...                 |
    |  10-31A   |                        Burglary                        |
    |  10-31B   |                        Robbery                         |
    |  10-31C   |                        Homicide                        |
    |  10-31D   |                       Kidnapping                       |
    |  10-31E   |                        Shooting                        |
    |   10-38   |                   Traffic stop on...                   |
    |   10-42   |                        Off duty                        |
    |   10-44   |                     Request for...                     |
    |   10-46   |                    Assist motorist                     |
    |   10-49   |           East bound green light out (etc.)            |
    |   10-56   |                    Drunk pedestrian                    |
    |   10-63   |                    Prepare to copy                     |
    |   10-70   |                          Fire                          |
    |   10-74   |                        Negative                        |
    |   10-76   |                      En route...                       |
    |   10-77   |            ETA (Estimated time of arrival)             |
    |   10-78   |                   Request assistance                   |
    |   10-79   | Notify coroner (to be done by phone whenever possible) |
    |   10-80   |                         Chase                          |
    |   10-89   |                      Bomb threat                       |
    |   10-90   |                 Alarm (type of alarm)                  |
    |   10-91   |                    Pick up prisoner                    |
    |   10-92   |                   Parking complaint                    |
    |   10-95   |                  Prisoner in custody                   |
    |   10-97   |                  Check traffic signal                  |
    |   10-98   |                   Prison/jail break                    |
    |   10-99   |                     Wanted/stolen                      |

## ICD-10

The International Classification of Diseases (ICD) is maintained by the World Health Organization. The examples below use the **U.S. ICD-10-CM clinical modification**, not the unmodified WHO ICD-10 or Germany's ICD-10-GM.

Descriptions follow the [CDC FY27 code files](https://www.cdc.gov/nchs/icd/icd-10-cm/files.html), applicable from October 1, 2026 through September 30, 2027. Injury and external-cause codes often need placeholders and a seventh character: `A` means initial encounter (active treatment, not necessarily the first visit), `D` subsequent encounter, and `S` sequela. Place-of-occurrence and activity codes add context; they do not themselves identify an injury.

??? info "ICD-10-CM examples"

    - `V96.15XA` - Hang-glider explosion injuring occupant, initial encounter
    - `V95.43XA` - Spacecraft collision injuring occupant, initial encounter
    - `V80.920A` - Occupant of animal-drawn vehicle injured in transport accident with military vehicle, initial encounter
    - `W58.12XA` - Struck by crocodile, initial encounter
    - `W56.12XA` - Struck by sea lion, initial encounter
    - `W59.22XD` - Struck by turtle, subsequent encounter
    - `W61.33XA` - Pecked by chicken, initial encounter
    - `W18.11XA` - Fall from or off toilet without subsequent striking against object, initial encounter
    - `W56.32XA` - Struck by other marine mammals, initial encounter
    - `Y35.113A` - Legal intervention involving injury by dynamite, suspect injured, initial encounter
    - `W16.222A` - Fall in (into) bucket of water causing other injury, initial encounter
    - `S30.870A` - Other superficial bite of lower back and pelvis, initial encounter
    - `Z62.1` - Parental overprotection
    - `Z62.898` - Other specified problems related to upbringing
    - `F22` - Delusional disorders (lycanthropy is a playful example, not this code's official definition)
    - `B04` - Monkeypox
    - `D29.0` - Benign neoplasm of penis
    - `V91.07XA` - Burn due to water-skis on fire, initial encounter
    - `Y92.146` - Swimming-pool of prison as the place of occurrence of the external cause
    - `Y92.253` - Opera house as the place of occurrence of the external cause
    - `X52.XXXA` - Prolonged stay in weightless environment, initial encounter
    - `W22.02XA` - Walked into lamppost, initial encounter
    - `Y93.D1` - Activity, knitting and crocheting (not an injury code, even if crocheting gets unexpectedly dangerous)
    - `A20.0` - Bubonic plague
    - `S10.87XA` - Other superficial bite of other specified part of neck, initial encounter (aka "vampire", unofficially)
    - `W55.21XA` - Bitten by cow, initial encounter

## PGP word list

The [PGP word list](https://en.wikipedia.org/wiki/PGP_word_list) makes byte sequences, such as key fingerprints, easier to compare aloud. Select the even word for byte positions 0, 2, 4, ... and the odd word for positions 1, 3, 5, ...; **position**, not the byte's numeric parity, selects the column.

For example, `E5 82` is "topmost Istanbul", whereas `82 E5` is "miser travesty". This is a spoken representation of bytes, not encryption or a password-generation scheme. Compare the complete fingerprint through a trusted channel.

??? info "PGP word list"

    | Hex | Even Word | Odd Word    |
    |-----|-----------|-------------|
    | 00  | aardvark  | adroitness  |
    | 01  | absurd    | adviser     |
    | 02  | accrue    | aftermath   |
    | 03  | acme      | aggregate   |
    | 04  | adrift    | alkali      |
    | 05  | adult     | almighty    |
    | 06  | afflict   | amulet      |
    | 07  | ahead     | amusement   |
    | 08  | aimless   | antenna     |
    | 09  | Algol     | applicant   |
    | 0A  | allow     | Apollo      |
    | 0B  | alone     | armistice   |
    | 0C  | ammo      | article     |
    | 0D  | ancient   | asteroid    |
    | 0E  | apple     | Atlantic    |
    | 0F  | artist    | atmosphere  |
    | 10  | assume    | autopsy     |
    | 11  | Athens    | Babylon     |
    | 12  | atlas     | backwater   |
    | 13  | Aztec     | barbecue    |
    | 14  | baboon    | belowground |
    | 15  | backfield | bifocals    |
    | 16  | backward  | bodyguard   |
    | 17  | banjo     | bookseller  |
    | 18  | beaming   | borderline  |
    | 19  | bedlamp   | bottomless  |
    | 1A  | beehive   | Bradbury    |
    | 1B  | beeswax   | bravado     |
    | 1C  | befriend  | Brazilian   |
    | 1D  | Belfast   | breakaway   |
    | 1E  | berserk   | Burlington  |
    | 1F  | billiard  | businessman |
    | 20  | bison     | butterfat   |
    | 21  | blackjack | Camelot     |
    | 22  | blockade  | candidate   |
    | 23  | blowtorch | cannonball  |
    | 24  | bluebird  | Capricorn   |
    | 25  | bombast   | caravan     |
    | 26  | bookshelf | caretaker   |
    | 27  | brackish  | celebrate   |
    | 28  | breadline | cellulose   |
    | 29  | breakup   | certify     |
    | 2A  | brickyard | chambermaid |
    | 2B  | briefcase | Cherokee    |
    | 2C  | Burbank   | Chicago     |
    | 2D  | button    | clergyman   |
    | 2E  | buzzard   | coherence   |
    | 2F  | cement    | combustion  |
    | 30  | chairlift | commando    |
    | 31  | chatter   | company     |
    | 32  | checkup   | component   |
    | 33  | chisel    | concurrent  |
    | 34  | choking   | confidence  |
    | 35  | chopper   | conformist  |
    | 36  | Christmas | congregate  |
    | 37  | clamshell | consensus   |
    | 38  | classic   | consulting  |
    | 39  | classroom | corporate   |
    | 3A  | cleanup   | corrosion   |
    | 3B  | clockwork | councilman  |
    | 3C  | cobra     | crossover   |
    | 3D  | commence  | crucifix    |
    | 3E  | concert   | cumbersome  |
    | 3F  | cowbell   | customer    |
    | 40  | crackdown | Dakota      |
    | 41  | cranky    | decadence   |
    | 42  | crowfoot  | December    |
    | 43  | crucial   | decimal     |
    | 44  | crumpled  | designing   |
    | 45  | crusade   | detector    |
    | 46  | cubic     | detergent   |
    | 47  | dashboard | determine   |
    | 48  | deadbolt  | dictator    |
    | 49  | deckhand  | dinosaur    |
    | 4A  | dogsled   | direction   |
    | 4B  | dragnet   | disable     |
    | 4C  | drainage  | disbelief   |
    | 4D  | dreadful  | disruptive  |
    | 4E  | drifter   | distortion  |
    | 4F  | dropper   | document    |
    | 50  | drumbeat  | embezzle    |
    | 51  | drunken   | enchanting  |
    | 52  | Dupont    | enrollment  |
    | 53  | dwelling  | enterprise  |
    | 54  | eating    | equation    |
    | 55  | edict     | equipment   |
    | 56  | egghead   | escapade    |
    | 57  | eightball | Eskimo      |
    | 58  | endorse   | everyday    |
    | 59  | endow     | examine     |
    | 5A  | enlist    | existence   |
    | 5B  | erase     | exodus      |
    | 5C  | escape    | fascinate   |
    | 5D  | exceed    | filament    |
    | 5E  | eyeglass  | finicky     |
    | 5F  | eyetooth  | forever     |
    | 60  | facial    | fortitude   |
    | 61  | fallout   | frequency   |
    | 62  | flagpole  | gadgetry    |
    | 63  | flatfoot  | Galveston   |
    | 64  | flytrap   | getaway     |
    | 65  | fracture  | glossary    |
    | 66  | framework | gossamer    |
    | 67  | freedom   | graduate    |
    | 68  | frighten  | gravity     |
    | 69  | gazelle   | guitarist   |
    | 6A  | Geiger    | hamburger   |
    | 6B  | glitter   | Hamilton    |
    | 6C  | glucose   | handiwork   |
    | 6D  | goggles   | hazardous   |
    | 6E  | goldfish  | headwaters  |
    | 6F  | gremlin   | hemisphere  |
    | 70  | guidance  | hesitate    |
    | 71  | hamlet    | hideaway    |
    | 72  | highchair | holiness    |
    | 73  | hockey    | hurricane   |
    | 74  | indoors   | hydraulic   |
    | 75  | indulge   | impartial   |
    | 76  | inverse   | impetus     |
    | 77  | involve   | inception   |
    | 78  | island    | indigo      |
    | 79  | jawbone   | inertia     |
    | 7A  | keyboard  | infancy     |
    | 7B  | kickoff   | inferno     |
    | 7C  | kiwi      | informant   |
    | 7D  | klaxon    | insincere   |
    | 7E  | locale    | insurgent   |
    | 7F  | lockup    | integrate   |
    | 80  | merit     | intention   |
    | 81  | minnow    | inventive   |
    | 82  | miser     | Istanbul    |
    | 83  | Mohawk    | Jamaica     |
    | 84  | mural     | Jupiter     |
    | 85  | music     | leprosy     |
    | 86  | necklace  | letterhead  |
    | 87  | Neptune   | liberty     |
    | 88  | newborn   | maritime    |
    | 89  | nightbird | matchmaker  |
    | 8A  | Oakland   | maverick    |
    | 8B  | obtuse    | Medusa      |
    | 8C  | offload   | megaton     |
    | 8D  | optic     | microscope  |
    | 8E  | orca      | microwave   |
    | 8F  | payday    | midsummer   |
    | 90  | peachy    | millionaire |
    | 91  | pheasant  | miracle     |
    | 92  | physique  | misnomer    |
    | 93  | playhouse | molasses    |
    | 94  | Pluto     | molecule    |
    | 95  | preclude  | Montana     |
    | 96  | prefer    | monument    |
    | 97  | preshrunk | mosquito    |
    | 98  | printer   | narrative   |
    | 99  | prowler   | nebula      |
    | 9A  | pupil     | newsletter  |
    | 9B  | puppy     | Norwegian   |
    | 9C  | python    | October     |
    | 9D  | quadrant  | Ohio        |
    | 9E  | quiver    | onlooker    |
    | 9F  | quota     | opulent     |
    | A0  | ragtime   | Orlando     |
    | A1  | ratchet   | outfielder  |
    | A2  | rebirth   | Pacific     |
    | A3  | reform    | pandemic    |
    | A4  | regain    | Pandora     |
    | A5  | reindeer  | paperweight |
    | A6  | rematch   | paragon     |
    | A7  | repay     | paragraph   |
    | A8  | retouch   | paramount   |
    | A9  | revenge   | passenger   |
    | AA  | reward    | pedigree    |
    | AB  | rhythm    | Pegasus     |
    | AC  | ribcage   | penetrate   |
    | AD  | ringbolt  | perceptive  |
    | AE  | robust    | performance |
    | AF  | rocker    | pharmacy    |
    | B0  | ruffled   | phonetic    |
    | B1  | sailboat  | photograph  |
    | B2  | sawdust   | pioneer     |
    | B3  | scallion  | pocketful   |
    | B4  | scenic    | politeness  |
    | B5  | scorecard | positive    |
    | B6  | Scotland  | potato      |
    | B7  | seabird   | processor   |
    | B8  | select    | provincial  |
    | B9  | sentence  | proximate   |
    | BA  | shadow    | puberty     |
    | BB  | shamrock  | publisher   |
    | BC  | showgirl  | pyramid     |
    | BD  | skullcap  | quantity    |
    | BE  | skydive   | racketeer   |
    | BF  | slingshot | rebellion   |
    | C0  | slowdown  | recipe      |
    | C1  | snapline  | recover     |
    | C2  | snapshot  | repellent   |
    | C3  | snowcap   | replica     |
    | C4  | snowslide | reproduce   |
    | C5  | solo      | resistor    |
    | C6  | southward | responsive  |
    | C7  | soybean   | retraction  |
    | C8  | spaniel   | retrieval   |
    | C9  | spearhead | retrospect  |
    | CA  | spellbind | revenue     |
    | CB  | spheroid  | revival     |
    | CC  | spigot    | revolver    |
    | CD  | spindle   | sandalwood  |
    | CE  | spyglass  | sardonic    |
    | CF  | stagehand | Saturday    |
    | D0  | stagnate  | savagery    |
    | D1  | stairway  | scavenger   |
    | D2  | standard  | sensation   |
    | D3  | stapler   | sociable    |
    | D4  | steamship | souvenir    |
    | D5  | sterling  | specialist  |
    | D6  | stockman  | speculate   |
    | D7  | stopwatch | stethoscope |
    | D8  | stormy    | stupendous  |
    | D9  | sugar     | supportive  |
    | DA  | surmount  | surrender   |
    | DB  | suspense  | suspicious  |
    | DC  | sweatband | sympathy    |
    | DD  | swelter   | tambourine  |
    | DE  | tactics   | telephone   |
    | DF  | talon     | therapist   |
    | E0  | tapeworm  | tobacco     |
    | E1  | tempest   | tolerance   |
    | E2  | tiger     | tomorrow    |
    | E3  | tissue    | torpedo     |
    | E4  | tonic     | tradition   |
    | E5  | topmost   | travesty    |
    | E6  | tracker   | trombonist  |
    | E7  | transit   | truncated   |
    | E8  | trauma    | typewriter  |
    | E9  | treadmill | ultimate    |
    | EA  | Trojan    | undaunted   |
    | EB  | trouble   | underfoot   |
    | EC  | tumor     | unicorn     |
    | ED  | tunnel    | unify       |
    | EE  | tycoon    | universe    |
    | EF  | uncut     | unravel     |
    | F0  | unearth   | upcoming    |
    | F1  | unwind    | vacancy     |
    | F2  | uproot    | vagabond    |
    | F3  | upset     | vertigo     |
    | F4  | upshot    | Virginia    |
    | F5  | vapor     | visitor     |
    | F6  | village   | vocalist    |
    | F7  | virus     | voyager     |
    | F8  | Vulcan    | warranty    |
    | F9  | waffle    | Waterloo    |
    | FA  | wallet    | whimsical   |
    | FB  | watchword | Wichita     |
    | FC  | wayside   | Wilmington  |
    | FD  | willow    | Wyoming     |
    | FE  | woodlark  | yesteryear  |
    | FF  | Zulu      | Yucatan     |

## NATO

The current NATO/ICAO spelling alphabet entered NATO use in 1956. **Alfa** and **Juliett** are deliberate official spellings, not spelling mistakes. The IPA columns retain a [historical pronunciation comparison](https://en.wikipedia.org/wiki/NATO_phonetic_alphabet); the 1950 label refers to an ICAO pronunciation study, not the adoption date of the current alphabet.

Letters. For current U.S. aviation use, see the [FAA phonetic alphabet and pronunciation table](https://www.faa.gov/air_traffic/publications/atpubs/aim_html/chap4_section_2.html#4-2-7); [NATO's history](https://www.nato.int/en/about-us/nato-history/history-by-theme/symbols-of-nato/nato-phonetic-alphabet) explains the 1956 adoption.

| Symbol | Code word      | DIN 5009 (2022) IPA | ICAO study (1950) IPA          | Respelling                  |
|--------|----------------|---------------------|--------------------------------|-----------------------------|
| A      | Alfa           | ˈalfa               | ˈælfa                          | AL fah                      |
| B      | Bravo          | ˈbravo              | ˈbraːˈvo                       | BRAH voh                    |
| C      | Charlie        | ˈtʃali or ˈʃali     | ˈtʃɑːli or ˈʃɑːli              | CHAR lee or SHAR lee        |
| D      | Delta          | ˈdɛlta              | ˈdeltɑ                         | DELL tah                    |
| E      | Echo           | ˈɛko                | ˈeko                           | ECK oh                      |
| F      | Foxtrot        | ˈfɔkstrɔt           | ˈfɔkstrɔt                      | FOKS trot                   |
| G      | Golf           | ˈɡɔlf               | ɡʌlf                           | golf                        |
| H      | Hotel          | hoˈtɛl              | hoːˈtel                        | ho TELL                     |
| I      | India          | ˈɪndia              | ˈindi.ɑ                        | IN dee ah                   |
| J      | Juliett        | ˈdʒuliˈɛt           | ˈdʒuːli.ˈet                    | JEW lee ETT                 |
| K      | Kilo           | ˈkilo               | ˈkiːlo                         | KEY loh                     |
| L      | Lima           | ˈlima               | ˈliːmɑ                         | LEE mah                     |
| M      | Mike           | ˈmai̯k              | mɑik                           | mike                        |
| N      | November       | noˈvɛmba            | noˈvembə                       | no VEM ber                  |
| O      | Oscar          | ˈɔska               | ˈɔskɑ                          | OSS cah                     |
| P      | Papa           | paˈpa               | pəˈpɑ                          | pah PAH                     |
| Q      | Quebec         | keˈbɛk              | keˈbek                         | keh BECK                    |
| R      | Romeo          | ˈromio              | ˈroːmi.o                       | ROW me oh                   |
| S      | Sierra         | siˈɛra              | siˈerɑ                         | see AIR rah                 |
| T      | Tango          | ˈtaŋɡo              | ˈtænɡo                         | TANG go                     |
| U      | Uniform        | ˈjunifɔm or ˈunifɔm | ˈjuːnifɔːm or ˈuːnifɔrm        | YOU nee form or OO nee form |
| V      | Victor         | ˈvɪkta              | ˈviktɑ                         | VIK tah                     |
| W      | Whiskey        | ˈwɪski              | ˈwiski                         | WISS key                    |
| X      | X-ray          | ˈɛksrei̯            | ˈeksˈrei                       | ECKS ray                    |
| Y      | Yankee         | ˈjaŋki              | ˈjænki                         | YANG key                    |
| Z      | Zulu           | ˈzulu               | ˈzuːluː                        | ZOO loo                     |

Numbers. This is a comparative reference, not one interchangeable NATO number alphabet. FAA English pronunciations, ITU composite forms (`unaone`, `bissotwo`, etc.), French transcriptions and historical military usage belong to different procedures. The digit IPA is illustrative, not an authoritative ICAO transcription. `00` and `000` below describe number groups, not single digits. The FAA uses **POINT** in frequencies; ICAO procedures use **DECIMAL**.

| Symbol          | Code word            | English                        | French                 | CCEB 2016        | FAA            | ITU-R 2007 (WRC-07)     | IMO (French)        | U.S. Navy 1957 | U.S. Army           |
|-----------------|----------------------|--------------------------------|------------------------|------------------|----------------|-------------------------|---------------------|----------------|---------------------|
| 1               | One, unaone          | WUN /ˈwʌn/                     | OUANN [ˈwan]           | wun              | wun            | OO-NAH-WUN              | OUNA-OUANN          | wun            | wun, won (USMC)     |
| 2               | Two, bissotwo        | TOO /ˈtuː/                     | TOU [ˈtu]              | too              | too            | BEES-SOH-TOO            | BIS-SO-TOU          | too            | too                 |
| 3               | Three, terrathree    | TREE /ˈtriː/                   | TRI [ˈtri]             | tree             | tree           | TAY-RAH-TREE            | TÉ-RA-TRI           | thuh-ree       | tree                |
| 4               | Four, kartefour      | FOW-er /ˈfoʊ.ə/                | FO eur [ˈfo.ør]        | FOW-er           | fow-er         | KAR-TAY-FOWER           | KAR-TÉ-FO-EUR       | fo-wer         | fow-er              |
| 5               | Five, pantafive      | FIFE /ˈfaɪf/                   | FA ÏF [ˈfaif]          | fife             | fife           | PAN-TAH-FIVE            | PANN-TA-FAIF        | fi-yiv         | fife                |
| 6               | Six, soxisix         | SIX /ˈsɪks/                    | SIKS [ˈsiks]           | six              | six            | SOK-SEE-SIX             | SO-XI-SICKS         | six            | six                 |
| 7               | Seven, setteseven    | SEV-en /ˈsɛv(ə)n/              | SÈV n [ˈsɛv.n]         | SEV-en           | sev-en         | SAY-TAY-SEVEN           | SÉT-TÉ-SEV'N        | seven          | sev-en              |
| 8               | Eight, oktoeight     | AIT /ˈeɪt/                     | EÏT [ˈeit]             | ait              | ait            | OK-TOH-AIT              | OK-TO-EIT           | ate            | ait                 |
| 9               | Nine, novenine       | NIN-er /ˈnaɪnə/                | NAÏ neu [ˈnainø]       | NINE-er          | nin-er         | NO-VAY-NINER            | NO-VÉ-NAI-NEU       | niner          | nin-er              |
| 0               | Zero, nadazero       | ZE-RO /ˈziːˈroʊ/               | ZI RO [ˈziˈro]         | ZE-ro            | zee-ro         | NAH-DAH-ZAY-ROH         | NA-DA-ZE-RO         | zero           | ze-ro               |
| 00              | Hundred              | HUN-dred /ˈhʌndrɛd/            | HUN-dred [ˈhœ̃drɛd]    | (zero zero)      | (hundred)      |                         |                     | hun-dred       |                     |
| 000             | Thousand             | TOU-SAND /ˈtaʊˈzænd/           | TAOU ZEND [ˈtauˈzɑ̃d]  | (zero zero zero) | (thousand)     |                         |                     | thow-zand      | tou-sand            |
| (decimal point) | Decimal, (FAA) point | DAY-SEE-MAL /ˈdeɪˈsiːˈmæl/     | DÈ SI MAL [ˈdɛˈsiˈmal] | (decimal)        | (point)        | DAY-SEE-MAL             | DÉ-SI-MAL           |                |                     |

Sources: [FAA AIM, section 4-2](https://www.faa.gov/air_traffic/publications/atpubs/aim_html/chap4_section_2.html) and the [pronunciation comparison and its source references](https://en.wikipedia.org/wiki/NATO_phonetic_alphabet).

## Timezone Codes

These military letter designations describe fixed UTC offsets. The longitude bands are idealized nautical zones, not civil time-zone borders or daylight-saving rules. **Zone description** uses the nautical sign convention: `UTC = local time + zone description`, so its sign is the inverse of the UTC offset.

`J` (Juliett) is conventionally used for local time without specifying a fixed UTC offset and is therefore not in this table. `N` means UTC−01:00, not UTC+13:00. For software, use an IANA time-zone identifier when local daylight-saving rules matter.

| Time zone name     | Degrees longitude  | Designation  letter | Zone description | Offset              |
|--------------------|--------------------|---------------------|------------------|---------------------|
| Alfa Time Zone     | 7.5 E to 22.5 E    | A                   | -1               | UTC+01:00           |
| Bravo Time Zone    | 22.5 E to 37.5 E   | B                   | -2               | UTC+02:00           |
| Charlie Time Zone  | 37.5 E to 52.5 E   | C                   | -3               | UTC+03:00           |
| Delta Time Zone    | 52.5 E to 67.5 E   | D                   | -4               | UTC+04:00           |
| Echo Time Zone     | 67.5 E to 82.5 E   | E                   | -5               | UTC+05:00           |
| Foxtrot Time Zone  | 82.5 E to 97.5 E   | F                   | -6               | UTC+06:00           |
| Golf Time Zone     | 97.5 E to 112.5 E  | G                   | -7               | UTC+07:00           |
| Hotel Time Zone    | 112.5 E to 127.5 E | H                   | -8               | UTC+08:00           |
| India Time Zone    | 127.5 E to 142.5 E | I                   | -9               | UTC+09:00           |
| Kilo Time Zone     | 142.5 E to 157.5 E | K                   | -10              | UTC+10:00           |
| Lima Time Zone     | 157.5 E to 172.5 E | L                   | -11              | UTC+11:00           |
| Mike Time Zone     | 172.5 E to 180     | M                   | -12              | UTC+12:00           |
| November Time Zone | 7.5 W to 22.5 W    | N                   | +1               | UTC−01:00           |
| Oscar Time Zone    | 22.5 W to 37.5 W   | O                   | +2               | UTC−02:00           |
| Papa Time Zone     | 37.5 W to 52.5 W   | P                   | +3               | UTC−03:00           |
| Quebec Time Zone   | 52.5 W to 67.5 W   | Q                   | +4               | UTC−04:00           |
| Romeo Time Zone    | 67.5 W to 82.5 W   | R                   | +5               | UTC−05:00           |
| Sierra Time Zone   | 82.5 W to 97.5 W   | S                   | +6               | UTC−06:00           |
| Tango Time Zone    | 97.5 W to 112.5 W  | T                   | +7               | UTC−07:00           |
| Uniform Time Zone  | 112.5 W to 127.5 W | U                   | +8               | UTC−08:00           |
| Victor Time Zone   | 127.5 W to 142.5 W | V                   | +9               | UTC−09:00           |
| Whiskey Time Zone  | 142.5 W to 157.5 W | W                   | +10              | UTC−10:00           |
| X-ray Time Zone    | 157.5 W to 172.5 W | X                   | +11              | UTC−11:00           |
| Yankee Time Zone   | 172.5 W to 180     | Y                   | +12              | UTC−12:00           |
| Zulu Time Zone     | 7.5 W to 7.5 E     | Z                   | 0                | UTC+00:00           |

Reference: [military time-zone designations](https://www.timeanddate.com/time/zones/military).

## Phone Codes

Verfügbarkeit hängt von Hersteller, Modell, Firmware, Telefon-App und Mobilfunkanbieter ab. Ein Servicecode ist nicht automatisch ein Android- oder iOS-Standard; manche Menüs ändern Einstellungen statt nur Informationen anzuzeigen.

Android (geräteabhängig)

- Android-Testinformationen auf unterstützten Geräten: `*#*#4636*#*#`
- Samsung-Testmenü: `*#0*#`
- Samsung-Akkuinformationen: `*#0228#`
- Älteres Samsung-Servicemenü: `*#197328640#`
- Samsung-Firmwareversion: `*#1234#`
- Ältere Samsung-Softwareversion: `*#1111#`
- Samsung-Hardwareversion: `*#2222#`
- Samsung-USB-Einstellungen: `*#0808#`
- Älteres LG-G3-D855-Servicemenü: `3845#*855#`
- LG-G3-D855-Servicemenü auf bestimmten Firmwareversionen: `*#546368#*855#`

iPhone

- Feldtestmodus öffnen: `*3001#12345#*`. Anzeige und verfügbare Messwerte unterscheiden sich nach iOS-Version, Modem und Mobilfunkanbieter ([Apple Developer Forums](https://developer.apple.com/forums/thread/13826)).

Historische iPhone-/Mobilfunkanbieter-Abfragen (keine zugesicherte Funktion aktueller iOS-Versionen)

- Eigene Rufnummer, historisch bei Telekom: `*135#` (anbieterabhängig, kein iPhone-spezifischer Code)
- SIM-Rufnummer: `*#5005*74663#`
- SMS-Zentrale: `*#5005*7672#`
- Mailboxeinstellungen: `*#5005*86#`

Historische GSM-Handset-Codes, insbesondere aus älteren Nokia-Code-Listen (keine iPhone-Funktionen)

- Enhanced-Full-Rate-Modus: `*3370#` / `#3370#` (aktivieren / deaktivieren, nur auf passenden älteren Geräten)
- Half-Rate-Modus: `*4720#` / `#4720#` (aktivieren / deaktivieren, nur auf passenden älteren Geräten)
- SIM-Clock-Stop-Status: `*#746025625#`

Die zuvor unter iPhone aufgeführten `*#1111#` und `*#2222#` gehören zu Samsung-Altlisten. `*#*#4636#*#*` war zusätzlich falsch geschrieben; die Android-Form steht oben. Für `*#7594#` ist die behauptete iPhone-Funktion „schnelles Herunterfahren“ nicht belegt.

Für aktuelle Samsung-Diagnosen ist [Samsung Members / Device care](https://www.samsung.com/us/support/answer/ANS10003632/) der dokumentierte Weg.

GSM-/3GPP-MMI-Codes

- Gerätekennung IMEI anzeigen (keine SIM-Kartennummer): `*#06#`
- SIM-PIN ändern: `**04*<alter PIN>*<neuer PIN>*<neuer PIN>#`
- SIM mit PUK entsperren und neue PIN setzen: `**05*<PUK>*<neuer PIN>*<neuer PIN>#`
- PIN2 ändern: `**042*<alte PIN2>*<neue PIN2>*<neue PIN2>#`
- PIN2 mit **PUK2** entsperren: `**052*<PUK2>*<neue PIN2>*<neue PIN2>#`

Die Werte in `<...>` ersetzen, nicht die Klammern eingeben. PIN/PUK betreffen die SIM, nicht die Bildschirmsperre. Falsche PUK-Eingaben können die SIM nach Ausschöpfen der Versuche dauerhaft sperren. Referenz: [3GPP TS 22.030, veröffentlicht als ETSI TS 122 030](https://www.etsi.org/deliver/etsi_ts/122000_122099/122030/16.00.00_60/ts_122030v160000p.pdf).
