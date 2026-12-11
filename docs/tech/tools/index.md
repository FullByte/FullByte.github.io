---
date: 2023-12-22
modified: 2026-12-11
description: Personal tools for organising information, transferring files, printing and scanning, reading feeds, and creating resumes.
tags:
- Tech
- Tools
---

# Tool Overview

## Sort Information

Obviously there are many approaches to this. I will explain how I sort information of relevance to me and hopefully some methods are interesting to you or help decide how to approach the topic so it works best for you.

My tooling and methods have changed over time and I expect them to change in future. Hopefully I will remember to update this page if I do so. My current approach focuses on two main things: plain-text formats and the right tool/place/format to store the information so I can easily use it when needed. Plain text here means a readable file format, not a requirement to leave storage or transport unencrypted.

Here is an overview of different plain-text information and where I store it:

- Blog/Doku: MkDocs -> Repo
- Notes: Logseq, Joplin, Obsidian -> DAV Sync
- Code Examples: Jupyter Notebooks -> Repo
- Code: Repo / Gist -> Repo
- Snippets: VSCode Snippets -> Repo
- One-liner: Navi -> Repo

The notes line describes my workflow, not a shared built-in sync feature: Joplin supports WebDAV directly; Logseq and Obsidian need suitable file-sync arrangements or plugins. Check each tool's concurrent-editing and sync requirements.

## Download Files

Download files, depending on your purpose with the following tools:

| Purpose  | 0xfab1                        | Tool                                             |
|----------|-------------------------------|--------------------------------------------------|
| Videos   | [yt-dlp](cli/yt-dlp.md)           | [yt-dlp](https://github.com/yt-dlp/yt-dlp)       |
| Torrents | [qbittorrent](files/qbittorrent.md) | [qbittorrent](https://www.qbittorrent.org/)      |
| IRC XDCC | [irc](collab/irc.md)                 | [mirc](https://www.mirc.com/)                    |
| Images   | [gallery-dl](cli/gallery-dl.md)   | [gallery-dl](https://github.com/mikf/gallery-dl) |
| Files    | [wget](cli/wget.md)               | [wget](https://ftp.gnu.org/gnu/wget/)            |

## Copy Files

The best tools to copy files, depending on source and destination:

| Destination     | 0xfab1                    | Tool                                                                                                 | Comment                                                                                            |
|-----------------|---------------------------|------------------------------------------------------------------------------------------------------|----------------------------------------------------------------------------------------------------|
| Cloud           | [rclone](files/rclone.md)       | [rclone](https://rclone.org/) | Optional client-side encryption with `crypt`; no vendor-specific client needed, but rclone itself is required. |
| Local drive/NAS | [RoboCopy](files/robocopy.md)   | [RoboCopy](https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/robocopy) | Included with Windows; `/MIR` mirrors directories and can delete destination files. |
| SFTP/WebDAV     | [WinSCP](files/winscp.md)       | [WinSCP](https://winscp.net)                                                                         | Scripting possible using winscp.com                                                                |
| Sync P2P        | [Syncthing](files/syncthing.md) | [Syncthing](https://syncthing.net/) | For a Windows GUI, see [SyncTrayzor v2](https://github.com/GermanCoding/SyncTrayzor); the [original SyncTrayzor](https://github.com/canton7/SyncTrayzor) is archived. |
| Backup Server   | [Restic](files/restic.md)       | [Restic](https://restic.net/) | Versioned backups with native local, SFTP, and cloud backends; rclone is optional. |

Mirroring/synchronisation is not automatically a versioned backup: deletions and unwanted changes can propagate. Test restoration and use an independent backup where needed. See [Syncthing's supported integrations](https://syncthing.net/downloads/) and [restic repository backends](https://restic.readthedocs.io/en/stable/030_preparing_a_new_repo.html).

## Convert Files

Depending on the file type, use the following tools to convert the original file into something else:

| File type     | 0xfab1                         | Tool                                   |
|---------------|--------------------------------|----------------------------------------|
| Text          | [Pandoc](cli/pandoc.md)            | [Pandoc](https://pandoc.org/)          |
| Audio & Video | [FFmpeg](cli/ffmpeg.md)            | [FFmpeg](https://ffmpeg.org/)          |
| Pictures      | [ImageMagick](cli/image-magick.md) | [ImageMagick](https://imagemagick.org) |
| eBooks        | [Calibre](files/calibre.md)          | [Calibre](https://calibre-ebook.com/)  |

## Print and Scan

For printing and scanning I personally prefer a laser printer with LAN support. Prefer built-in or driverless support where your model supports it; some devices still require a model-specific driver or plugin. Check the printer/scanner's supported protocols rather than assuming LAN support is enough.

### Windows

For scanning on Windows I prefer [NAPS2](https://www.naps2.com).

Alternatively try [VueScan](https://www.hamrick.com/).

### Linux

#### Print

Modern IPP-compatible printers often support driverless printing. For scanning, compatible eSCL/WSD devices can use [SANE's airscan backend](https://manpages.ubuntu.com/manpages/noble/man5/sane-airscan.5.html); HPLIP is **not universally required**. For supported HP models, use the [HP print and scan drivers for Linux](https://developers.hp.com/hp-linux-imaging-and-printing), with a proprietary plugin only if the model requires it.

Prefer your distribution's current HPLIP packages and model-specific instructions. The following manual-install procedure is retained for **Ubuntu 20.04 as historical guidance**; its standard security maintenance ended in May 2025 (extended coverage is separate).

- Download the latest [hplip drivers](https://sourceforge.net/projects/hplip/files/). Check this [overview](https://developers.hp.com/hp-linux-imaging-and-printing/gethplip) if the link is not working.
- Run the script with ```sh hplip-<version>.run``` and go through the steps.
- If your model requires it, install the matching [HPLIP plugin](https://developers.hp.com/hp-linux-imaging-and-printing/plugins) with `hp-plugin -i`. This is not a second run of the HPLIP driver installer; the plugin version must match the installed HPLIP version.
- Now run the HP Device Manager or your scan tool of choice, e.g., SimpleScan or gscan2pdf.

#### Scan

Install SimpleScan

Run settings commands as your desktop user, not with `sudo`. Check available keys with `gsettings list-keys org.gnome.SimpleScan`; settings/backend support can vary by installed version.

``` sh
sudo apt-get install simple-scan

gsettings set org.gnome.SimpleScan jpeg-quality 85
gsettings set org.gnome.SimpleScan brightness -10
gsettings set org.gnome.SimpleScan contrast 25
```

JPEG quality is on a 0–100 scale; brightness and contrast use -100–100 with 0 meaning no adjustment in the [upstream schema](https://github.com/GNOME/simple-scan/blob/master/data/org.gnome.SimpleScan.gschema.xml). Scanner backends may not support every adjustment.

Install gscan2pdf

``` sh
sudo apt-get install gscan2pdf
sudo apt-get install tesseract-ocr-deu
```

`tesseract-ocr-deu` supplies German OCR data; install the appropriate language package for your documents.

## RSS

RSS (Rich Site Summary or Really Simple Syndication) is a family of web-feed formats. Atom is a separate format that most feed readers also support. Many sites use one of these formats to publish updates.

### YouTube

YouTube's `videos.xml` feeds use **Atom**. Append the actual channel/playlist ID to these URL patterns; a channel ID is not an `@handle`. The `user` form refers to legacy usernames and is not a general replacement for channel IDs. Availability depends on the resource and YouTube's current feed support.

- User : <https://www.youtube.com/feeds/videos.xml?user=>
- Channel : <https://www.youtube.com/feeds/videos.xml?channel_id=>
- Playlist : <https://www.youtube.com/feeds/videos.xml?playlist_id=>

### GitHub

Append `.atom` to a repository's **commit-history URL** to subscribe in a feed reader. This is an Atom feed, not an arbitrary single-commit URL transformation.

For example:

- Link: <https://github.com/FullByte/FullByte.github.io/commits/main>
- Atom feed: <https://github.com/FullByte/FullByte.github.io/commits/main.atom>

Add the Atom link to your feed reader to get notified on updates.

## Privacy Link List

A list of lists and overviews on privacy tools. A tool's value depends on your threat model, configuration, and behaviour; replacing an app alone does not guarantee privacy or anonymity.

### Links

- [Briar](https://briarproject.org/)
- [Browser Fingerprint](https://amiunique.org/fp)
- [Defensive Computing Checklist](https://www.defensivecomputingchecklist.com/)
- [EFF Surveillance Self-Defense](https://ssd.eff.org/)
- [Magisk](https://github.com/topjohnwu/Magisk)
- [Mobile Messenger overview](https://www.securemessagingapps.com/)
- [Open Source alternatives](https://github.com/GorvGoyl/clone-wars)
- [Open Source alternatives](https://www.opensourcealternative.to/)
- [Prism-break](https://prism-break.org/en/all)
- [Privacy Guides](https://www.privacyguides.org)
- [privacy is sexy](https://privacy.sexy/)
- [privacy test](https://privacytests.org/)
- [Switching software](https://switching.software)
- [The Hitchhiker’s Guide to Online Anonymity](https://anonymousplanet.org/guide.html)
- [use plaintext in emails](https://useplaintext.email)

### Client Alternatives

If you can't or don't want to use platform alternatives you can at least use different clients/alternative websites, text only offerings from a given source.

Great Browser Plugin to automatically redirect to some of these services: <https://github.com/libredirect/libredirect>

This is a reference catalog, not a guarantee that every service or public instance is still available. Platform changes can break alternative frontends, and their operators can see connection metadata. Plain-text presentation does not mean HTTPS is optional.

| Service    | Client                                                                                                                                                                                                                                         |
|------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Video      | [newpipe](https://newpipe.net/) and [Piped](https://piped.video) and [Invidious](https://docs.invidious.io/instances/)                                                                                                                         |
| Social     | [Twitter](https://nitter.net), [Instagram/Bibliogram](https://bibliogram.art/) (**discontinued**, retained as a historical reference), [Reddit](https://teddit.net/) or [old Reddit](https://old.reddit.com/), [Tumblr](https://www.tumbex.com/) |
| World News | [NPR](https://text.npr.org/), [Google News](http://68k.news/), [CNN](https://lite.cnn.com/en),  [CBC](https://www.cbc.ca/lite/trending-news), [The Guardian](https://guardian.gyford.com/), [New York Times](https://www.nytimes.com/timeswire) |
| Tech News  | [skimfeed](https://skimfeed.com/), [Hacker News](https://hackerweb.app/)                                                                                                                                                                       |
| Search     | [SearXNG](https://github.com/searxng/searxng), [instances](https://searx.space/), [startpage](https://www.startpage.com), [DuckDuckGo](https://duckduckgo.com/), [millionshort](https://millionshort.com/)                                     |
| Maps       | [OSM](https://www.openstreetmap.org), [Qwant Maps](https://www.qwant.com/maps) (standalone service discontinued; historical reference) |
| Music      | [libre.fm](https://libre.fm/)                                                                                                                                                                                                                  |

[Bibliogram's author discontinued the project in 2022](https://cadence.moe/blog/2022-09-01-discontinuing-bibliogram); [Qwant Maps closed in 2024](https://wiki.openstreetmap.org/wiki/Qwant_Maps). Check maintenance and instance availability before relying on any of the other entries.

### Fediverse

More info about the [Fediverse](https://fediverse.party/en/fediverse/).

Alternatives to:

- Facebook: [Friendica](https://friendi.ca)
- GoodReads: [BookWyrm](https://joinbookwyrm.com)
- Instagram: [Pixelfed](https://pixelfed.org)
- MeetUp: [Mobilizon](https://joinmobilizon.org)
- Podcasting: [Castopod](https://castopod.org)
- Reddit: [Lemmy](https://join-lemmy.org)
- Social Media: [Mastodon](https://joinmastodon.org)
- Soundcloud: [Reel2Bits](https://reel2bits.org)
- Spotify: [Funkwhale](https://funkwhale.audio)
- Twitter: [Pleroma](https://pleroma.social/) and [Misskey](https://join.misskey.page/en-US/)
- YouTube: [PeerTube](https://joinpeertube.org)

### Android Apps

#### Open board

100% FOSS keyboard, based on AOSP. The original repository redirects to `openboard-team/openboard`; check current maintenance and releases before installing a keyboard, which handles sensitive input.

- Github: <https://github.com/dslul/openboard>
- f-droid: <https://f-droid.org/packages/org.dslul.openboard.inputmethod.latin/>

#### Gadgetbridge

- homepage: <https://gadgetbridge.org/>
- f-droid: <https://f-droid.org/packages/nodomain.freeyourgadget.gadgetbridge/>
- Source: <https://codeberg.org/Freeyourgadget/Gadgetbridge/>

### DRM

Buy DRM free products (Media, Software,..)

- <https://www.defectivebydesign.org/guide>

## Resume

Ways to create a CV/resume.

### Templates

Inspiring tools/templates:

- <https://www.canva.com/search/templates?q=resume>
- <https://jsonresume.org/themes/>

### JSON Resume

[JSON Resume](https://jsonresume.org) is an open-source JSON resume format. Create HTML or PDF output using the [CLI](https://jsonresume.org/cli). The [original CLI repository](https://github.com/jsonresume/resume-cli) is archived; development moved to the [JSON Resume monorepo](https://github.com/jsonresume/jsonresume.org/tree/master/packages/cli), with the same `resume-cli` npm package name. Use a current supported Node.js LTS release and follow the CLI's requirements.

- Install globally: `npm install -g resume-cli`, or invoke without a global install using `npx --package=resume-cli resume --help`.
- Create initial json file: ```resume init```
- Edit `resume.json` and validate with resume validate: ```resume validate```
- Create a PDF: ```resume export resume.pdf```
- Create a HTML file: ```resume export resume.html```
- Preview locally: ```resume serve``` (not a production hosting service)

To use other [themes](https://jsonresume.org/themes/) browse and select what you prefer (and follow their config/install doc.)

Example for theme [kendall](https://github.com/LinuxBozo/jsonresume-theme-kendall):

``` bash
cd ~/path/to/resume/
git clone https://github.com/LinuxBozo/jsonresume-theme-kendall
cp resume.json ./jsonresume-theme-kendall/resume.json
cd jsonresume-theme-kendall
npm install
resume export resume.pdf --theme .
resume export resume.html --theme .
resume serve --theme .
```

### Man page + curl

Create a [Linux manual-page-formatted](https://www.man7.org/linux/man-pages/man7/man.7.html) file which can be downloaded and interpreted using the [man](https://www.kernel.org/doc/man-pages/) command.

I created a markdown file and converted it using [pandoc](https://pandoc.org/). Use [definition-lists](https://pandoc.org/MANUAL.html#definition-lists) and [metadata-blocks](https://pandoc.org/MANUAL.html#metadata-blocks) to pimp the file if you like (not really needed for our incentive of creating a CV)

Convert the file as follows

``` pandoc
pandoc --standalone --to man cv.md -o cv.7
```

To read the created local man page simply run: ```man ./cv.7```

If the file is hosted online:

- Windows: use [groff](https://www.gnu.org/software/groff/#downloading) or [mandoc](https://embedeo.org/ws/doc/man_windows/), or install WSL and follow the Linux/macOS shell example below.
- Linux/macOS: download to a unique temporary file, check HTTP/download success, then open the file with `man`. This avoids showing an error page or a stale shared `/tmp/cv.7` file as a resume.

``` sh
cv_file=$(mktemp) || exit 1
trap 'rm -f "$cv_file"' EXIT
curl --fail --silent --show-error --location --proto '=https' --proto-redir '=https' \
  --output "$cv_file" https://cv.example.com/cv.7 &&
  man "$cv_file"
```

I uploaded my `cv.7` file to <https://cv.fromm.rocks/cv.7>. Access to subdomain "cv" is password protected using htaccess.

For password-protected hosting, use HTTPS and let curl prompt for the password: `curl --fail --show-error --user username https://cv.example.com/cv.7`. Avoid passwords in shell history and process arguments.

Alternatively, use GNU wget's password prompt: `wget --https-only --http-user=username --ask-password https://cv.example.com/cv.7`.

Combine authentication with the guarded download to read a CV using `man` :)

``` sh
cv_file=$(mktemp) || exit 1
trap 'rm -f "$cv_file"' EXIT
curl --fail --silent --show-error --location --proto '=https' --proto-redir '=https' --user username \
  --output "$cv_file" https://cv.example.com/cv.7 &&
  man "$cv_file"
```
