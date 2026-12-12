---
date: 2023-12-22
modified: 2026-12-12
description: Obsidian community plugins and publishing selected notes with Quartz.
tags:
- Tech
- Tools
---

# Obsidian

| What          | Where                      |
|---------------|----------------------------|
| Official Page | <https://obsidian.md/>     |
| Docs          | <https://help.obsidian.md> |

## Community Plugins

### Obsidian Git

Open **Settings > Community plugins**, disable Restricted mode only if you trust the plugins you intend to run, and browse for [Obsidian Git](https://github.com/Vinzent03/obsidian-git). Install **and enable** it.

Desktop use requires Git and a configured repository/remote; installing the plugin alone does not create a working backup. Keep credentials in your Git credential manager or SSH setup, not in notes. Mobile support has different limitations; follow the plugin's current documentation.

The screenshots below document my settings at the time; controls and labels can change between plugin versions. Automatic commits/pushes can include unintended files, so review your tracked files and `.gitignore` before enabling them. Git sync/history is not a separate backup, especially when deletions propagate.

![obsidian_git](_obsidian_git_install.webp)

I use shortcuts for commit and push as follows:

![obsidian_git](_obsidian_git_shortcuts.webp)

These are my Obsidian Git settings:

Automatic settings:

![obsidian_git_settings](_obsidian_git_settings1.webp)

Commit message settings:

![obsidian_git_settings](_obsidian_git_settings2.webp)

Backup settings:

![obsidian_git_settings](_obsidian_git_settings3.webp)

Miscellaneous settings

![obsidian_git_settings](_obsidian_git_settings4.webp)

Advanced settings

![obsidian_git_settings](_obsidian_git_settings5.webp)

### Templater

Create Obsidian template files with [Templater](https://github.com/SilentVoid13/Templater). This community plugin differs from Obsidian's built-in Templates plugin and can execute JavaScript; use trusted templates and do not enable system-command features casually.

## Static Website

There are plenty of ways to generate a static website from Markdown. Current [Quartz 5](https://quartz.jzhao.xyz/) supports Obsidian-style notes and uses Node.js/TypeScript, **not Hugo**. Its current prerequisites are Node.js **22.22 or newer** and npm **10.9.2 or newer**; check the installation guide when upgrading.

For a new, separate Quartz site:

``` sh
git clone https://github.com/jackyzha0/quartz.git
cd quartz
npm i
npx quartz create
npx quartz build --serve
```

The create command prompts for site/template/content settings and installs the selected plugins. Preview at <http://localhost:8080>. Publish only an explicitly selected set of notes and assets in the site's `content` directory; do not copy or symlink an entire private vault and assume drafts/ignore rules will prevent disclosure.

You can open the publishable notes folder as an Obsidian vault. In **Settings > Files & Links**, choose a link format supported by your site and optionally enable automatic internal-link updates. The built-in Templates plugin and an **Insert template** hotkey are optional authoring conveniences, not Quartz build requirements.

Older Quartz 3 instructions used [Hugo Extended](https://gohugo.io/) and `make serve`; those are historical and do not apply to current Quartz. Follow the guide for the version of an existing site rather than mixing generations.
