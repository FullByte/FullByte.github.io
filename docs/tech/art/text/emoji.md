---
date: 2025-06-26
modified: 2025-06-26
description: Emoji in domain names and URL paths, plus DEC double-height terminal experiments.
tags:
- Tech
- Art
---

# Emoji

## Emojis in URLs

Punycode encodes Unicode domain labels in an ASCII-compatible form prefixed with `xn--`. For example, a browser can convert `🍕.ws` to `xn--vi8h.ws` before a DNS lookup.

Strict IDNA2008 excludes emoji. Browsers commonly use [Unicode UTS #46 compatibility processing](https://www.unicode.org/reports/tr46/), which can accept symbols excluded by IDNA2008. Registration still depends on the registry's rules and the registrar's support. The `.ws` registry publishes an [emoji mapping table](https://www.website.ws/WSEmojiMappingTable.txt).

DNS itself is not limited to letters, digits, and hyphens: [RFC 2181, section 11](https://www.rfc-editor.org/rfc/rfc2181.html#section-11) permits arbitrary label bytes within its length limits. Hostname and IDNA rules are a separate layer. For IDNs used as web hostnames, DNS and web-host configuration normally use the ASCII form.

### Punycode examples

These show raw Punycode encoding, without IDNA mapping or registry validation:

| Domain | Raw ASCII form |
| --- | --- |
| 🍕.ws | xn--vi8h.ws |
| 😀.com | xn--e28h.com |
| ☕️☕️.to | xn--53ha3896nba.to |
| münchen.de | xn--mnchen-3ya.de |
| café.fr | xn--caf-dma.fr |
| 東京.jp | xn--1lqs71d.jp |

The coffee example contains two U+FE0F emoji-presentation selectors. Raw Punycode preserves them, but UTS #46 removes them during mapping. For example, Node.js's `domainToASCII('☕️☕️.to')` returns `xn--53ha.to`. A successful conversion of `😀.com` does not mean `.com` accepts emoji registrations.

### Which components matter?

| Component | Role |
| --- | --- |
| Browser/application | Maps and validates the input. The address bar may show the ASCII form rather than emoji. |
| Registry and registrar | Decide which labels can be registered and provide an input method for them. |
| DNS hosting | Serves records for the ASCII form; emoji glyph rendering is irrelevant here. |
| Web hosting | Configures the ASCII hostname for routing and virtual hosts. |
| Certificate authority | Validates domain control and certificate eligibility. [Public TLS rules](https://cabforum.org/working-groups/server/baseline-requirements/) use ASCII names; individual CA policies also apply. |
| Fonts and renderer | Determine whether emoji display correctly, not whether DNS resolves the name. |

### Paths and queries

Emoji in a URL path or query do not require an emoji domain. Browsers serialize them using UTF-8 percent-encoding; the server/application must decode that representation appropriately. For example, `https://example.com/🍕` becomes `https://example.com/%F0%9F%8D%95`.

## DECDHL

### Examples

[DECDHL](https://invisible-island.net/xterm/ctlseqs/ctlseqs.html) (DEC Double-Height Line) uses `ESC # 3` for the top half and `ESC # 4` for the bottom half of a double-height, double-width line. Print the same text on two adjacent lines to form the complete result. `ESC # 5` selects a normal single-width line.

Support depends on the terminal and font. The final `ESC # 5` below applies to the new line after the artwork, so subsequent output uses normal sizing without changing the displayed halves:

```sh
printf '\033#3Hello world 👋\n\033#4Hello world 👋\n\033#5'
```

![emoji-console-large-text](_emoji-console-large-text.webp)

Using different emoji on the two lines creates a visual mashup of their halves:

```sh
printf '\033#3🧠\n\033#4👽\n\033#5'
```

```sh
printf '\033#3😑\n\033#4😶\n\033#5'
```

Example output:

![emoji-console-mix](_emoji-console-mix.webp)

### Checking DECDHL Support

[This Bash script](_testDECDHL.sh) probes cursor behavior using terminal position reports. Run it in an interactive UTF-8 terminal with `stty`, `tput`, and normal autowrap enabled. It reads replies from `/dev/tty`, times out after one second per query, and restores the terminal's input settings and the probe lines' normal sizing.

```sh
bash _testDECDHL.sh
```

Example result:

```txt
EMOJI=1, DECDHL=0, DECDHL_EMOJI=0
```

This output means:

- `EMOJI=1`: The test glyph `✅` advanced the cursor by two columns.
- `DECDHL=0`: The ASCII probe did not observe wrapping consistent with `ESC # 3`.
- `DECDHL_EMOJI=0`: That wrapping behavior was not observed for the double-width test emoji, or the emoji-width test did not pass.

This is a heuristic, not a portable capability query. Cursor reports do not prove that the top and bottom halves render correctly, and a zero is not definitive evidence of missing support. Use the visual examples to check the actual result. Missing or malformed cursor replies make the script exit with an error instead of reporting all zeros.
