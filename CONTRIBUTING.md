# Contributing

Corrections, clearer explanations, working links and useful additions are welcome.
For a small typo or broken link, a pull request is enough. Open an issue first for
larger changes so we can agree on the scope.

## Local Setup

Fork the repository and create a branch from `main`. Follow the
[README setup instructions](README.md#quick-start) to create a virtual environment
and install `requirements.txt`. CI uses Python 3.12.

Run commands from the repository root with the virtual environment activated:

```shell
python site_manager.py serve
```

Open <http://127.0.0.1:8000> to preview your changes.

## Content

- Website pages live in `docs/`. Keep the existing language, personal voice and
  heading structure where possible.
- Add YAML frontmatter with `date`, `modified`, `description` and `tags` to new
  pages; see [Frontmatter & RSS](README.md#frontmatter--rss).
- Use relative links for internal pages and keep images and other project assets
  beside the page that uses them. Prefix asset names with `_`.
- Prefer WebP for photos. Keep download links, attribution and source references
  intact when editing existing pages.
- Check commands and factual claims against the relevant version or source.
  Include enough context to make instructions usable.

## Checking Changes

Build and check the site before submitting:

```shell
python -m mkdocs build
python site_manager.py test
python site_manager.py check
```

`test` checks the built output, so run it after the build. `check` checks media
references in the source pages. Preview affected pages to check their layout,
links and media.

For the full automation pipeline, use `python site_manager.py build`. It also
updates statistics, converts images and deletes converted originals.
`build --no-optimize` skips image conversion but still updates statistics.
Keep unrelated generated changes out of your pull request.

## Pull Requests

Target `main` and use the pull request template. Describe what changed and why,
link any related issue, and include the commands you ran with their results.
Screenshots help when changing layouts or other visible behavior.

Keep changes focused. Use commit messages such as `docs: correct an audio setup`
or `fix: repair media path handling`.

## Community

Participation follows the [Code of Conduct](CODE_OF_CONDUCT.md).
Security reporting is covered by the [Security Policy](SECURITY.md).
