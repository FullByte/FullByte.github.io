---
date: 2023-12-22
modified: 2025-01-27
description: HTML and CSS references, JavaScript helpers, browser APIs, and static-page encryption
tags:
- Tech
- Scripting
---

# Basics

Web references and small, reusable examples for HTML, CSS, and JavaScript.

- HTML interactions: <https://htmx.org/>
- HTML starter templates: <https://htmlboilerplates.com/>

## Standards

HTTP status codes

- <https://statuses.vercel.app/>
- <https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status>
- <https://http.cat/>

Example text and pictures

- <https://picsum.photos/>
- <https://www.loremipsum.de/>
- <https://lipsum.com/>

Other references

- Browser standards: <https://browseraudit.com>
- TLS configuration: <https://ssl-config.mozilla.org/>
- Security.txt: <https://securitytxt.org/>
- Web app manifests: <https://www.pwabuilder.com/generate>

## HTML

``` txt
  ##  ##  ######  ##   ##  ##
  ##  ##    ##    ### ###  ##
  ######    ##    ## # ##  ##
  ##  ##    ##    ##   ##  ##
  ##  ##    ##    ##   ##  ######
(((((((((((((((((((((((((((((((((((
(((((((((((((((((/////////////(((((
(((((((((((((((((/////////////(((((
(((((((                     //(((((
 ((((((                     //((((
 ((((((    ((((((/////////////((((
 ((((((     (((((/////////////((((
 ((((((                    ///((((
  (((((                    ///(((
  (((((((((((((((//////    ///(((
  ((((((    (((((/////     ///(((
  ((((((                   ///(((
   (((((((               /////((
   ((((((((((((((/////////////((
   ((((((((((((((//////(((((((((
          (((((((((((((((
```

### Show Base64 images

Replace the placeholder with Base64-encoded image bytes and match the MIME type to the image format.

``` html
<img src="data:image/png;base64,BASE64_IMAGE_BYTES" alt="Description of the image">
```

### Link Trick

The click handler changes `href` before the browser follows the link.

``` html
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Link Trick</title>
  <script>
    function tricked() {
      document.getElementById("naughty").href = "https://example.org/";
    }
  </script>
</head>
<body>
  <a href="https://example.com/" onclick="tricked()" id="naughty">example.com</a>
</body>
</html>
```

### Empty HTML file template

``` html
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="">
    <title>Minimal base.html</title>
</head>
<body>

</body>
</html>
```

### Data list

`datalist` suggests values; it does not restrict the input to those options.

``` html
<label for="input">Search for a word:</label>
<input list="datalist" id="input" name="example">
<datalist id="datalist">
  <option value="type"></option>
  <option value="random"></option>
  <option value="words"></option>
  <option value="in"></option>
  <option value="the"></option>
  <option value="input"></option>
</datalist>
```

### Encrypt a static page

[StatiCrypt](https://github.com/robinmoisson/staticrypt) encrypts HTML and produces a password-prompt page that decrypts it in the browser.

``` sh
npx staticrypt index.html
```

This prompts for a password and writes `encrypted/index.html`. To specify the password explicitly, use `npx staticrypt index.html -p "YOUR_PASSWORD"`; it is not a second positional argument. StatiCrypt v3 uses WebCrypto, so serve the generated page over HTTPS or localhost.

### Example 404s

Great examples from other pages.

#### Financial Times

[Financial Times 404 Error page](https://www.ft.com/0xfab1):

Why wasn't this page found?

We asked some leading economists.

- Stagflation: The cost of pages rose drastically, while the page production rate slowed down.
- General economics: There was no market for it.
- Liquidity traps: We injected some extra money into the technology team but there was little or no interest so they simply kept it, thus failing to stimulate the page economy.
- Pareto inefficiency: There exists another page that will make everyone better off without making anyone worse off.
- Supply and demand: Demand increased and a shortage occurred.
- Classical economics: There is no such page. We are not going to interfere.
- Keynesian economics: Aggregate demand for this page did not necessarily equal the productive capacity of the website.
- Malthusianism: Unchecked, exponential page growth outstripped the pixel supply. There was a catastrophe, and now the population is at a lower, more sustainable level.
- Neo-Malthusianism: To avoid unchecked, exponential page growth outstripping the pixel supply and leading to an inevitable catastrophe, we prevented this page from being conceived.
- Marxism: The failure of this page to load is a consequence of the inherent contradictions in the capitalist mode of production.
- Laissez Faire Capitalism: We know this page is needed, but we can't force anyone to make it.
- Monetarism: The government has limited the number of pages in circulation.
- Efficient Markets Hypothesis: If you had paid enough for the page, it would have appeared.
- Moral Hazard: Showing you this page would only encourage you to want more pages.
- Tragedy of the Commons: Everyone wanted to view this page, but no-one was willing to maintain it.
- Game theory: By not viewing this page you help everyone else get better pages.
- Mercantilism: The page is hosted by a foreign web server and is therefore banned to ensure the supremacy of our own software.
- Trickle-down: High taxes on content publishers prevented them hiring the person who would have written this page.
- Speculative bubble: The page never actually existed and was fundamentally impossible, but everyone bought into it in a frenzy and it's all now ending in tears.
- Socialism: If you were to get the page you wanted you might get a better page than someone else, which would be unfair. This way at least everyone gets the same.
- Behavioural economics: The influence of psychological factors caused you to act in a manner that would not be expected of a purely rational actor.
- Theory of the second best: The best outcome was unachievable, so you have arrived here instead.

## CSS

``` txt
        ####    ####    ####
       ##  ##  ##      ##
       ##       ####    ####
       ##  ##      ##      ##
        ####    ####    ####
(((((((((((((((((((((((((((((((((((
(((((((((((((((((/////////////(((((
(((((((((((((((((/////////////(((((
(((((((                    ///(((((
 ((((((                    ///((((
 ((((((((((((((((        /////((((
 (((((((((((        //////////((((
 (((((((                   ///((((
  ((((((                   ///(((
  (((((((((((((((//////    ///(((
  (((((((    ((((//////    ///(((
  (((((((                  ///(((
   (((((((               /////((
   ((((((((((((((/////////////((
   ((((((((((((((//////(((((((((
          (((((((((((((((
```

### Links

Learn CSS

- <https://web.dev/learn/css/>

CSS tools

- <http://www.patternify.com/>
- <http://css3generator.com/>
- <https://3dbook.xyz/>
- <https://spritegen.website-performance.org/>

CSS templates

- NES <https://nostalgic-css.github.io/NES.css/>
- Windows 98 <https://jdan.github.io/98.css/>
- Windows XP <https://botoxparty.github.io/XP.css/>
- Windows 7 <https://khang-nd.github.io/7.css/>
- Windows 10 <https://github.com/jianzhongli/csswin10>
- BOOTSTRA.386 <http://kristopolous.github.io/BOOTSTRA.386/>
- Text-based user interface <https://github.com/vinibiavatti1/TuiCss>
- Mac OS 8.1 <https://github.com/npjg/classic.css>
- Amiga Workbench <https://github.com/renkman/Renkbench>
- AnderShell 3000 <https://github.com/andersevenrud/retro-css-shell-demo>
- Paper <https://www.getpapercss.com/>
- LaTeX <https://latex.vercel.app/>
- Commodore 64 <http://pixelambacht.nl/2013/css3-c64/>
- Old Internet / Geo for Bootstrap (historical theme) <https://github.com/divshot/geo-bootstrap>

Lists of others

- sw-yx spark-joy <https://github.com/sw-yx/spark-joy>

### CSS reset

A CSS reset template ([source](https://www.joshwcomeau.com/css/custom-css-reset/)). What it does:

- Use a more-intuitive box-sizing model
- Remove default margin
- Allow percentage-based heights in the application
- Add accessible line-height
- Improve text rendering
- Improve media defaults
- Remove built-in form typography styles
- Avoid text overflows
- Create a root stacking context

``` css
*, *::before, *::after {
  box-sizing: border-box;
}

* {
  margin: 0;
}

html, body {
  height: 100%;
}

body {
  line-height: 1.5;
  -webkit-font-smoothing: antialiased;
}

img, picture, video, canvas, svg {
  display: block;
  max-width: 100%;
}

input, button, textarea, select {
  font: inherit;
}

p, h1, h2, h3, h4, h5, h6 {
  overflow-wrap: break-word;
}

#root, #__next {
  isolation: isolate;
}
```

### ASCII border

``` html
<div class="broider"><br></div>
```

``` css
.broider {
    border-image: url("data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAFQAAABUCAYAAAAcaxDBAAAC4UlEQVR4Xu2cQXLjMAwE4/fllofm5vcllaOoqnS1B5KtZPa2S5AEmgOQouS9vS1/3j/ev9Z/m/z7/fN+S8Yj/9LxLY91vl1w5HAC46dvGjD5l45foAuBApWSf3mFrg4evcJ2fOuftacUJ3/X+W6pAySwdHzb39oXKJwSChQkbgFZ+8srlEoEtduaRvYF2pSfffIixTXlKcflwf3pQKmGyHi1+bTi6OBvHbT+nf4svwZkHbb2FmDqX4ECcbuABXo0UEoRW/SpplkFkH/Ubuez9vqyt0C3S7a7HKEVpVOAXcG06Ft/0/lsfFXoQjzNwMsBJcVMZxTNd/mUpwAL9MUvO2gBq9DhBRwHanfddcXTcyrNT+NTf9seb0p2wgKFY0WBbglUoVYRYD9+OUK74rD/eri0plJ8BSqXpEAP3gPW9ahCpxVqLwPSRzvpf2x+dnzxt02pwzExGCD1z/Yv0OEFKdACdUXCpmy6R1ShVWgV6ggMW5+e8lQz0vjoUS0d3/ZPn+XX+U7/nVKBDv+SrkALVFURTHmqqVZx6aagonvAOPVPv6SbntAuyAOMVJfp+PAVyPSEBbrUVAskXRAltweMU/+a8nCDnwqmKT+cgQVaoA8Uyl+6PL2G2nBsTbLjp/bps318sLcBFCjsggW6JVCFHiyY3SsQq0Brn5YAqnn2c0ny3/pboEC0QJdPvknRVSjc175cypPE7UHY2qf3saTI6fhWf/V7eQvI2hfo8M9UCrRANxo4PeVpV6V2WwPpPXqaEU+voQSM2gv05NfS/26XJwVS+59XKAGgdgvI2tP8afvutsmeEymlrIMWkLW3/lj7ArXE5OVJfGxK/bOKs/apf9R/XKEUYHrOO7vEEECKJ1ZogW7/O88CtZJc7Hef4qS7fBV6cYUevYBWsJdXaIFCzSFAtiTRLkzzVaFAIF0QAozfh9K57+gVtveXNmCyt+345UiBOqQF6nihdYEiImewAv0GkuAMuOoLGeUAAAAASUVORK5CYII=") 28 / 28px / 0 round;
    border-width: 28px;
    border-style: solid;
}
```

## JavaScript

![javascript](_javascript.webp)

### Libraries

- d3.js (data visualization): <https://d3js.org/>
- three.js (3D graphics): <https://threejs.org/>

### Integers

#### Greatest common divisor (GCD)

The Euclidean algorithm repeatedly replaces the pair with the divisor and remainder. Take absolute values so the result is nonnegative; `gcd(0, 0)` returns `0`.

``` js
function gcd(x, y) {
  if (!Number.isSafeInteger(x) || !Number.isSafeInteger(y)) {
    throw new TypeError("GCD requires safe integers");
  }
  x = Math.abs(x);
  y = Math.abs(y);
  while (y !== 0) {
    [x, y] = [y, x % y];
  }
  return x;
}
```

#### Even or odd number

Return `true` for an even integer, including negative integers, and `false` otherwise.

``` js
const isEven = num => Number.isInteger(num) && num % 2 === 0;
```

#### Factorial

Multiply the integers from `2` to `n`; `0!` is `1`. This Number-based version accepts `0` through `170`. Results above `18!` can lose integer precision; use BigInt when exact larger results are needed.

``` js
function factorial(n) {
  if (!Number.isInteger(n) || n < 0 || n > 170) {
    throw new RangeError("Factorial requires an integer from 0 to 170");
  }
  let result = 1;
  for (let i = 2; i <= n; i++) {
    result *= i;
  }
  return result;
}
```

#### Prefix an integer with zeros

`length` is the minimum number of digits, not a truncation limit. Keep a negative sign outside the padded digits.

``` js
function PrefixInteger(num, length) {
  if (!Number.isSafeInteger(num) || !Number.isSafeInteger(length) || length < 0) {
    throw new RangeError("Expected a safe integer and a nonnegative digit width");
  }
  const digits = Math.abs(num).toString().padStart(length, "0");
  return num < 0 ? "-" + digits : digits;
}

PrefixInteger(-12, 4); // "-0012"
PrefixInteger(12345, 3); // "12345"
```

### String manipulation

#### Sort characters in a string

Iterate over Unicode code points, sort using `localeCompare()`, and recombine with `join('')`. The order follows the runtime's locale.

``` js
const sortCharactersInString = str =>
  [...str].sort((a, b) => a.localeCompare(b)).join("");
```

#### Capitalize the first letter

Uppercase the first code point and retain the rest. An empty string stays empty.

``` js
function capitalize(str) {
  const [first = "", ...rest] = str;
  return first.toUpperCase() + rest.join("");
}
```

#### Anagrams of a string (with duplicates)

Recursively place each character before all permutations of the remaining characters. Repeated letters produce duplicate results; the number of results grows as `n!`.

``` js
function anagrams(str) {
  const letters = [...str];
  if (letters.length === 0) return [""];
  return letters.flatMap((letter, i) =>
    anagrams(letters.slice(0, i).concat(letters.slice(i + 1)).join(""))
      .map(rest => letter + rest)
  );
}
```

#### Escape a regular expression

Escape regex metacharacters before inserting literal text into a pattern.

``` js
const escapeRegExp = str =>
  str.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
```

#### String converter

Use `escapeRegExp` from the previous example. Match literal keys, trying longer keys first so `bb` wins over `b`. Replacements are made in one pass.

``` js
function CreateTranslator(translationTable) {
  const keys = Object.keys(translationTable).sort((a, b) => b.length - a.length);
  if (keys.some(key => key.length === 0)) {
    throw new RangeError("Translation keys must not be empty");
  }
  if (keys.length === 0) return str => str;
  const pattern = new RegExp(keys.map(escapeRegExp).join("|"), "g");
  return str => str.replace(pattern, match => String(translationTable[match]));
}

const translationTable = { a: 1, bb: 2, b: 3, c: 4 };
const MyTranslator = CreateTranslator(translationTable);
MyTranslator("aabbbc"); // "11234"
```

#### Escape and unescape HTML entities

Escape `&`, `<`, `>`, and quotes for HTML text or quoted attribute values. Non-ASCII characters can remain UTF-8 text.

The decoder uses the browser's entity parser rather than a hand-maintained table. It decodes named and numeric references once, leaving literal tags as text.

``` js
function escapeHtml(str) {
  const entities = { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" };
  return str.replace(/[&<>"']/g, char => entities[char]);
}

function unescapeHtml(str) {
  const textarea = document.createElement("textarea");
  textarea.innerHTML = str.replace(/</g, "&lt;");
  return textarea.value;
}
```

### Arrays

#### Filter out non-unique values

Keep only values that occur exactly once. Map keys use the same equality rules as Set keys: `NaN` matches `NaN`, and objects are compared by reference.

``` js
function nonRepeating(arr) {
  const counts = new Map();
  for (const value of arr) {
    counts.set(value, (counts.get(value) || 0) + 1);
  }
  return arr.filter(value => counts.get(value) === 1);
}
// nonRepeating([1, 2, 2, 3, 4, 4, 5]) => [1, 3, 5]
```

#### Flatten an array

Recursively flatten nested arrays.

``` js
const flatten = arr =>
  arr.reduce((acc, value) => acc.concat(Array.isArray(value) ? flatten(value) : value), []);
```

#### Average of an array of numbers

Sum the values and divide by the number of elements. If the sum overflows, scale the values before adding instead. Reject empty arrays, missing elements, and non-finite numbers explicitly.

``` js
function average(arr) {
  if (arr.length === 0) throw new RangeError("Cannot average an empty array");
  for (const value of arr) {
    if (!Number.isFinite(value)) throw new TypeError("Average requires finite numbers");
  }
  const total = arr.reduce((acc, value) => acc + value, 0);
  return Number.isFinite(total)
    ? total / arr.length
    : arr.reduce((acc, value) => acc + value / arr.length, 0);
}
```

#### Count occurrences of a value

Filter using strict equality and count the matches.

``` js
const countOccurrences = (arr, value) => arr.filter(item => item === value).length;
```

#### Difference between arrays

Keep values from the first array that are absent from the second. Duplicates in the first array are preserved.

``` js
const difference = (arr, values) => arr.filter(value => !values.includes(value));
```

#### First, last, and all but the last

`first` and `last` return `undefined` for an empty array. `initial` returns an array without its final element, or `[]` for an empty array.

``` js
const first = arr => arr[0];
const last = arr => arr.at(-1);
const initial = arr => arr.slice(0, -1);
```

#### Intersection between arrays

Keep values from the first array that also occur in the second. Duplicates in the first array are preserved.

``` js
const intersection = (arr, values) => arr.filter(value => values.includes(value));
```

#### Powerset

Start with the empty subset. For each value, add a copy of every existing subset with that value included. There are `2^n` subsets for `n` input elements.

``` js
const powerset = arr =>
  arr.reduce((acc, value) => acc.concat(acc.map(subset => [value].concat(subset))), [[]]);
```

#### Unique values of an array

Use Set and spread syntax to discard duplicates while preserving first-occurrence order.

``` js
const unique = arr => [...new Set(arr)];
// unique([1, 2, 2, 3, 4, 4, 5]) => [1, 2, 3, 4, 5]
```

#### Sum of an array of numbers

Add each value to an accumulator initialized to `0`. An empty array sums to `0`.

``` js
const sum = arr => arr.reduce((acc, value) => acc + value, 0);
```

### Functions

#### Currying

If enough arguments have been supplied, call the function; otherwise return a function accepting the remaining arguments. This uses `f.length`, so functions with rest parameters or defaults need separate arity handling.

``` js
const curry = f =>
  (...args) =>
    args.length >= f.length ? f(...args) : (...otherArgs) => curry(f)(...args, ...otherArgs);
```

#### Measure time taken by a function

Use `performance.now()` around a synchronous call. Log elapsed milliseconds and return the function's result; this does not measure completion of an asynchronous function.

``` js
function timeTaken(f, ...args) {
  const start = performance.now();
  const result = f(...args);
  console.log(performance.now() - start);
  return result;
}
```

### Graphics

#### RGB to hexadecimal

Convert three integer channels (`0` through `255`) into a six-digit hexadecimal string without a leading `#`.

``` js
function rgbToHex(r, g, b) {
  const channels = [r, g, b];
  if (channels.some(value => !Number.isInteger(value) || value < 0 || value > 255)) {
    throw new RangeError("RGB channels must be integers from 0 to 255");
  }
  return channels.map(value => value.toString(16).padStart(2, "0")).join("");
}
```

### Randomize

#### Randomize the order of an array

Use Fisher-Yates rather than a random sort comparator. This mutates the input array; pass `[...arr]` to shuffle a copy.

``` js
function randomizeOrder(arr) {
  for (let i = arr.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [arr[i], arr[j]] = [arr[j], arr[i]];
  }
  return arr;
}
```

#### Random number in a range

Interpolate between finite bounds, with `min <= max`. Floating-point rounding can reach the upper bound; equal bounds return that value.

``` js
function randomInRange(min, max) {
  if (!Number.isFinite(min) || !Number.isFinite(max) || min > max) {
    throw new RangeError("Expected finite bounds with min <= max");
  }
  const fraction = Math.random();
  return min * (1 - fraction) + max * fraction;
}
```

#### UUID generator

Generate a version 4 UUID using the Crypto API. In browsers, `crypto.randomUUID()` requires HTTPS or localhost. [RFC 9562](https://www.rfc-editor.org/rfc/rfc9562.html) replaces the older [RFC 4122](https://www.ietf.org/rfc/rfc4122.txt).

``` js
const uuid = () => crypto.randomUUID();
```

### Browser APIs

#### Keyboard event logger

Log keys from this textarea to the local console in batches of up to 1,024 events, or after 1.5 seconds without a key event. Run the script after the textarea exists.

``` html
<label for="key-log-input">Type to inspect keyboard events:</label>
<textarea id="key-log-input"></textarea>
```

``` js
(() => {
  const input = document.getElementById("key-log-input");
  if (!input) throw new Error("Missing key-log-input textarea");
  const buffer = [];
  const limit = 1024;
  const delay = 1500;
  let start = Date.now();
  let timeout = null;

  function harvest() {
    clearTimeout(timeout);
    if (buffer.length === 0) return;
    const end = Date.now();
    console.log({ c: buffer.splice(0), s: start, e: end });
    start = end;
  }

  input.addEventListener("keydown", event => {
    buffer.push({ k: event.key, t: Date.now() });
    clearTimeout(timeout);
    if (buffer.length >= limit) {
      harvest();
    } else {
      timeout = setTimeout(harvest, delay);
    }
  });
})();
```

#### Viewport

Read the `view-mode` cookie and update an existing viewport meta element. `desktop` selects a fixed layout width; missing or other values select the device width. Browser zoom remains enabled.

``` html
<meta name="viewport" content="width=device-width, initial-scale=1.0">
```

``` js
function setViewModeFromCookie() {
  const viewport = document.querySelector('meta[name="viewport"]');
  if (!viewport) throw new Error("Missing viewport meta element");
  const cookie = document.cookie.split(";")
    .map(part => part.trim())
    .find(part => part.startsWith("view-mode="));
  const mode = cookie ? decodeURIComponent(cookie.slice("view-mode=".length)) : "mobile";
  viewport.setAttribute("content", mode === "desktop"
    ? "width=1024, initial-scale=1.0"
    : "width=device-width, initial-scale=1.0");
}

setViewModeFromCookie();
```

#### URL parameters

Pass `location.search` or a query string, not a full URL. URLSearchParams decodes percent escapes and `+` spaces; Object.fromEntries returns an object with the last value for each repeated key. Empty queries produce `{}`, and keys without `=` have an empty string value. Use `URLSearchParams.getAll()` when every repeated value is needed.

``` js
const getUrlParameters = query => Object.fromEntries(new URLSearchParams(query));
// getUrlParameters("?q=hello+world&tag=a&tag=b&empty")
// => { q: "hello world", tag: "b", empty: "" }
```

#### Scroll to top

Use the browser's native scrolling animation instead of maintaining a requestAnimationFrame loop.

``` js
const scrollToTop = () => window.scrollTo({ top: 0, behavior: "smooth" });
```

#### Add a page to favorites

Use **Ctrl+D** on Windows/Linux or **Cmd+D** on macOS. Modern browsers do not expose a cross-browser JavaScript API for adding bookmarks. The old `window.external.AddFavorite()` example was Internet Explorer-specific.

#### 534 ways to reload the page with JavaScript

534 ways sounded impressive; you usually need one.

``` js
location.reload();
```

The old list mostly repeated dot/bracket notation and `window`/`self` aliases. `window.location.reload()` is the same call. The useful distinction is between reloading and navigation:

- `location.reload()` reloads the current URL.
- `location.assign(location.href)` navigates to the current URL; navigation can create a history entry.
- `location.replace(location.href)` navigates while replacing the current history entry.

Navigation to the same URL with a fragment can be a same-document operation rather than a reload. `reload(true)` is a Firefox-only cache-bypass extension, not a portable hard-refresh command.

### Brainfuck interpreter

This interpreter uses wrapping 8-bit cells and a tape that extends in both directions. End-of-input writes `0`; non-instruction characters are ignored. Unmatched brackets throw SyntaxError, and exceeding `maxSteps` throws rather than silently returning partial output.

``` js
function runBrainfuck(code, input = "", maxSteps = 100000) {
  if (!Number.isSafeInteger(maxSteps) || maxSteps <= 0) {
    throw new RangeError("maxSteps must be a positive safe integer");
  }
  const instructions = [...code].filter(char => "><+-.,[]".includes(char));
  const jumps = new Map();
  const stack = [];
  for (let i = 0; i < instructions.length; i++) {
    if (instructions[i] === "[") stack.push(i);
    if (instructions[i] === "]") {
      if (stack.length === 0) throw new SyntaxError("Unmatched ]");
      const opening = stack.pop();
      jumps.set(opening, i);
      jumps.set(i, opening);
    }
  }
  if (stack.length !== 0) throw new SyntaxError("Unmatched [");

  const cells = new Map();
  let pointer = 0;
  let inputPointer = 0;
  let steps = 0;
  let output = "";
  for (let pc = 0; pc < instructions.length; pc++) {
    if (steps++ >= maxSteps) throw new RangeError("Brainfuck step limit exceeded");
    const cell = cells.get(pointer) || 0;
    switch (instructions[pc]) {
      case ">": pointer++; break;
      case "<": pointer--; break;
      case "+": cells.set(pointer, (cell + 1) & 255); break;
      case "-": cells.set(pointer, (cell - 1) & 255); break;
      case ".": output += String.fromCharCode(cell); break;
      case ",":
        cells.set(pointer, inputPointer < input.length ? input.charCodeAt(inputPointer++) & 255 : 0);
        break;
      case "[": if (cell === 0) pc = jumps.get(pc); break;
      case "]": if (cell !== 0) pc = jumps.get(pc); break;
    }
  }
  return output;
}

const code = "++++++++++[>+++++++>++++++++++>+++>+<<<<-]>++.>+.+++++++..+++.>++.<<+++++++++++++++.>.+++.------.--------.>+.>.";
console.log(runBrainfuck(code)); // "Hello World!\n"
```
