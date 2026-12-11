---
date: 2023-12-22
modified: 2026-12-11
description: Markdown examples, GitHub-specific behavior, and the extensions enabled on this MkDocs site.
tags:
- Tech
- Standards
---

# Markdown

Markdown has several dialects. Core formatting, extensions such as tables and footnotes, and GitHub's platform features are not the same thing. The rendered examples below use this site's Python-Markdown configuration.

``` txt
#######   ,#####. .#####.
  ###    ########.########
  ###    #################
  ###    `###############'
  ###     `#############'
  ###       `#########'
  ###         `#####'
#######         `#'

####     ####     ###
#####   #####     ###
######.######     ###
### ##### ###     ###
###  ###  ###   #######
###   #   ###    #####
###       ###     ###
###       ###      #
```

## Basic Markdown Formatting

### Headings

    # This is an <h1> tag
    ## This is an <h2> tag
    ### This is an <h3> tag
    #### This is an <h4> tag
    ##### This is an <h5> tag
    ###### This is an <h6> tag
    
### Emphasis

    *This text will be italic*
    _This will also be italic_
    
    **This text will be bold**
    __This will also be bold__
    
    _You **can** combine them_
    
Result:

*This text will be italic*

_This will also be italic_

**This text will be bold**

__This will also be bold__

_You **can** combine them_

### Lists

**Unordered:**

    * Milk
    * Bread
        * Wholegrain
    * Butter

Result:

* Milk
* Bread
    * Wholegrain
* Butter

**Ordered:**

    1. Tidy the kitchen  
    2. Prepare ingredients  
    3. Cook delicious things

Result:

1. Tidy the kitchen  
2. Prepare ingredients  
3. Cook delicious things

### Images

    ![Alt Text](url)

Result:

![M'lady meme](https://i.imgur.com/v8IVDka.jpg)

### Links

    [link](https://example.com)

Result:

[link](https://example.com)

Use relative paths for other pages on this site, for example `[Names](names.md)`, and fragment links for headings, such as `[Headings](#headings)`.

### Blockquotes

    As Kanye West said:

    > We're living the future so
    > the present is our past.

Result:

As Kanye West said:

> We're living the future so
> the present is our past.

### Horizontal Rules

    ---

Result:

---

### Code Snippets

Indenting a block by four spaces creates an indented code block. Leave a blank line before it; inside a list, the indentation is relative to the list item's content. Indented blocks do not specify a syntax-highlighting language.

    .my-link {
        text-decoration: underline;
    }

Result:

    .my-link {
        text-decoration: underline;
    }

### Reference Lists & Titles

    **The quick brown [fox][1], jumped over the lazy [dog][2].**

    [1]: https://en.wikipedia.org/wiki/Fox "Wikipedia: Fox"
    [2]: https://en.wikipedia.org/wiki/Dog "Wikipedia: Dog"

Result:

**The quick brown [fox][1], jumped over the lazy [dog][2].**

[1]: https://en.wikipedia.org/wiki/Fox "Wikipedia: Fox"
[2]: https://en.wikipedia.org/wiki/Dog "Wikipedia: Dog"

### Escaping

    \*literally\*

Result:

\*literally\*

### Embedding HTML

    <button type="button" class="button-save large">Big Fat Button</button>

Result:

<button type="button" class="button-save large">Big Fat Button</button>

This is an HTML-only demonstration button with no click handler. Raw HTML support and sanitization depend on the renderer; GitHub strips unsupported tags and attributes. Markdown inside an HTML block may require an additional extension.

## Advanced Markdown

These features depend on the renderer or its extensions; they are not all part of core Markdown or the formal GitHub Flavored Markdown specification.

### Strike-throughs

    ~~deleted words~~

Result:

~~deleted words~~

### Highlights

Supported here by `pymdownx.mark`; also supported by some other renderers, including [Ghost](https://ghost.org/):

    ==oooh fancy==

Result:

==oooh fancy==

### Automatic Links

The angle-bracket form works without a bare-URL linking extension:

    <https://ghost.org>

Result:

<https://ghost.org>

GitHub also links bare URLs such as `https://ghost.org`. Do not assume another renderer does; use `<URL>` or `[label](URL)` for a portable link.

### Markdown Footnotes

Supported here by the `footnotes` extension and by several other renderers. Footnotes are not part of the formal GFM specification.

    The quick brown fox[^1] jumped over the lazy dog[^2].

    [^1]: Foxes are red
    [^2]: Dogs are usually not red

Result:

The quick brown fox[^1] jumped over the lazy dog[^2].

[^1]: Foxes are red
[^2]: Dogs are usually not red

## GitHub Flavored Markdown

Tables, task lists, and strikethrough are GFM extensions. GitHub's issue links, commit links, mentions, and notifications additionally depend on the GitHub platform; they are not provided by a standalone GFM parser.

### Syntax Highlighting

    ```javascript
    function fancyAlert(arg) {
      if(arg) {
        console.log(arg);
      }
    }
    ```

Result:

```javascript
function fancyAlert(arg) {
  if(arg) {
    console.log(arg);
  }
}
```

### Task Lists

    - [x] @mentions, #refs, [links](https://example.com), **formatting**, and <del>tags</del> supported
    - [x] list syntax required (any unordered or ordered list supported)
    - [x] this is a complete item
    - [ ] this is an incomplete item

Result:

- [x] @mentions, #refs, [links](https://example.com), **formatting**, and <del>tags</del> supported
- [x] list syntax required (any unordered or ordered list supported)
- [x] this is a complete item
- [ ] this is an incomplete item

### Tables

Separate cells with pipes `|` and put a delimiter row of at least three hyphens per column below the header. Colons in the delimiter row control alignment. Escape a literal pipe in a cell as `\|`, including inside inline code.

    First Header | Second Header
    ------------ | -------------
    Content from cell 1 | Content from cell 2
    Content in the first column | Content in the second column

Result:

First Header | Second Header
------------ | -------------
Content from cell 1 | Content from cell 2
Content in the first column | Content in the second column

### SHA references

In GitHub conversation fields, a recognized commit SHA can become a link to the commit. This does not happen automatically in repository Markdown files, wikis, or on this MkDocs site. The examples below are literal syntax demonstrations.

    16c999e8c71134401a78d4d46435517b2271d6ac
    mojombo@16c999e8c71134401a78d4d46435517b2271d6ac
    mojombo/github-flavored-markdown@16c999e8c71134401a78d4d46435517b2271d6ac

### Issue references within a repository

In GitHub conversations, `#number` references an issue or pull request in the current repository. Use `owner/repo#number` for another repository; `owner#number` is not the documented cross-repository syntax. Repository Markdown files and wikis need explicit links instead.

    #1
    mojombo/github-flavored-markdown#1

### Username @mentions

GitHub supports `@username` and `@organization/team` mentions. In eligible conversations they can generate notifications, subject to access and notification settings. A mention in a repository Markdown file, a code block, or this MkDocs page does not notify anyone.

### Emoji

GitHub supports emoji and shortcuts such as `:smile:`. This site does not enable a shortcode extension, so use the Unicode emoji itself or expect the shortcut to remain literal.

References: [CommonMark](https://spec.commonmark.org/), [GFM specification](https://github.github.com/gfm/), and [GitHub's autolink documentation](https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/autolinked-references-and-urls).

## Markdown Interpreters

### mkdocs

MkDocs is a static-site generator, not a Markdown dialect. It uses [Python-Markdown](https://python-markdown.github.io/) and enables extensions through [`markdown_extensions` in `mkdocs.yml`](https://www.mkdocs.org/user-guide/configuration/#markdown_extensions).

On this site, MkDocs supplies tables and a table of contents. The configuration additionally enables:

- `footnotes` and `attr_list` for footnotes and element attributes.
- `pymdownx.superfences`, `pymdownx.highlight`, and `pymdownx.inlinehilite` for fenced blocks and syntax highlighting.
- `pymdownx.tasklist`, `pymdownx.mark`, `pymdownx.tilde`, and `pymdownx.caret` for task lists, highlights, strikethrough/subscripts, and superscripts.
- `pymdownx.details`, `pymdownx.tabbed`, `pymdownx.keys`, and `pymdownx.arithmatex` for collapsible sections, tabs, key labels, and math markup.

An extension can emit markup that also needs CSS or JavaScript. For example, math markup still needs a compatible math renderer to typeset it.

### Mermaid

JavaScript based diagramming and charting tool that renders Markdown-inspired text definitions to create and modify diagrams dynamically.

https://mermaid.js.org/

Mermaid code needs a Mermaid renderer; a fenced block labelled `mermaid` alone does not guarantee a diagram. This site's configuration does not load Mermaid JavaScript.

### Argdown

A simple syntax for complex argumentation

- Docs: <https://argdown.org/>
- Source: <https://github.com/christianvoigt/argdown>
- VS Code Extension: <https://marketplace.visualstudio.com/items?itemName=christianvoigt.argdown-vscode>
- CLI Tool: `npm install -g @argdown/cli`
