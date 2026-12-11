---
date: 2023-12-22
modified: 2026-12-11
description: A reference catalog of terminal tools for browsing, collaboration, development, media, files, and everyday tasks.
tags:
- Tech
- Tools
---

# CLI Tools

This catalog includes current and historical projects. Check releases, supported platforms, and external API requirements before installing; a reference is not a guarantee of continued maintenance.

Use distribution packages or isolated environments for Python applications (`pipx` or a virtual environment), rather than `sudo pip`. Review package/installer sources before running them. Terminal recordings and sharing tools can expose output, credentials, and files; use trusted peers and suitable network access controls.

## Browser

- w3m Browser: <http://w3m.sourceforge.net/>
- Googler: <https://github.com/jarun/googler> (archived; historical reference)
- DuckDuckGo: <https://github.com/jarun/ddgr> (historical TTY browser: <https://duckduckgo.com/tty/>)
- Twitter: [rainbowstream](https://github.com/orakaro/rainbowstream) (legacy client; check current API access/compatibility before installing in an isolated Python environment)

## Collaborate

- Chat: <https://weechat.org/> `sudo apt-get install weechat` ([Documentation](https://weechat.org/files/doc/devel/weechat_quickstart.en.html))
- Chat: <https://github.com/irssi/irssi> e.g. `sudo apt install irssi`
- Stream Terminal Session: <https://github.com/miguelmota/streamhut>
- Share Files using QR code: <https://github.com/claudiodangelis/qrcp>
- GPG: <https://github.com/orhun/gpg-tui>
- Video-Chat: <https://github.com/dialup-inc/ascii>

## Dev

- [git interactive rebase tool](https://github.com/MitMaro/git-interactive-rebase-tool)
- System resource monitor: <https://github.com/aristocratos/btop>
- Kanban boards: [kanban.bash](https://github.com/coderofsalvation/kanban.bash), [taskell](https://github.com/smallhadroncollider/taskell)
- JSON Tools: [jless](https://github.com/PaulJuliusMartinez/jless), [ijq](https://sr.ht/~gpanders/ijq), [fx](https://github.com/antonmedv/fx)
- SQL IDE for the terminal: <https://github.com/tconbeer/harlequin>
- GitHub Dashboard: <https://github.com/dlvhdr/gh-dash>

## Android

- adb: <https://developer.android.com/studio/releases/platform-tools>

## Network

- [termshark](https://github.com/gcla/termshark)

## File Transfer

- Sync <https://www.etebase.com/> → <https://www.etesync.com/>
- Sync <https://syncthing.net/> (synchronisation is not an independent versioned backup)
- Send Files: <https://github.com/magic-wormhole/magic-wormhole>
- BitTorrent Client: [rtorrent](https://github.com/rakshasa/rtorrent) and [mabel](https://github.com/smmr-software/mabel)
- IPFS: <https://ipfs.io>
- transfer.sh: <https://github.com/dutchcoders/transfer.sh>
- croc: <https://github.com/schollz/croc>

## Games

- nudoku is a ncurses based sudoku game. <https://bronevichok.ru/ttygames/#nudoku>
- Chess: [littlewing](https://github.com/vinc/littlewing) and [chess-tui](https://github.com/thomas-mauran/chess-tui)
- Solitaire: <https://github.com/mpereira/tty-solitaire>

## Work with files

- File Explorer: <https://github.com/sayanarijit/xplr> or <https://github.com/MHNightCat/superfile>
- Photo Search Tool: <https://github.com/yurijmikhalevich/rclip>
- Terminal UI for SQLite: <https://github.com/mathaou/termdbms>
- Search in PDFs: <https://pdfgrep.org/>
- Plot Stats in Terminal: <https://github.com/red-data-tools/YouPlot>

## Money

- Stocks <https://github.com/achannarasappa/ticker>
- CoinMon <https://github.com/bichenkk/coinmon>

## Music

- Beets: <https://github.com/beetbox/beets> (install in an isolated Python environment)
- Musikcube (local music library/player/server): <https://github.com/clangen/musikcube>
- Background Noise: <https://github.com/JaDogg/noisebox>
- Spotify: [spotify-tui](https://github.com/Rigellute/spotify-tui) or [ncspot](https://github.com/hrkfdn/ncspot)
- Visualize audio in the terminal with [paura](https://github.com/tyiannak/paura) ([Example video](https://www.youtube.com/watch?v=YEi9AmA-07s))
- [Coltrane](https://github.com/pedrozath/coltrane) is a music theory library with a command-line interface

## Read News

- Wikipedia: [fetch](https://github.com/yashsinghcodes/fetch) or [wik](https://github.com/yashsinghcodes/wik)
- Hacker News: [haxor-news](https://github.com/donnemartin/haxor-news) or [circumflex](https://github.com/bensadeh/circumflex)
- RSS Reader: [Newsboat](https://github.com/newsboat/newsboat)

## Office Tools

- Mail: [aerc](https://aerc-mail.org/) or [mblaze](https://github.com/leahneukirchen/mblaze) or [mutt](http://www.mutt.org/)
- Calendar: [Calcurse](https://www.calcurse.org), ([Calcure](https://github.com/anufrievroman/calcure))
- Charts: <https://github.com/irevenko/tsukae>
- Time Tracker: <https://github.com/jotaen/klog>
- Text Editor: <https://micro-editor.github.io/>
- plaintext accounting tool: <https://github.com/simonmichael/hledger>
- CSV pretty printer: <https://github.com/alexhallam/tv>
- CSV processing: <https://github.com/medialab/xan>
- Bits, bytes and address calculator: <https://github.com/jarun/bcal>
- Code Editor: <https://micro-editor.github.io/>
- [DOOIT](https://github.com/kraanzu/dooit) is a TUI todo manager

## Learn

- Flashcards: <https://github.com/TBS1996/speki>
- [TermTyper](https://github.com/kraanzu/termtyper) is a typing application to level up your fingers!

## Pictures

- [Catimg](https://github.com/posva/catimg)

## 3D

- [Consol3](https://github.com/Victormeriqui/Consol3)  is a software renderer that executes entirely on the CPU and uses the console as the display for output.

## Video

- Record the terminal with [asciinema](https://asciinema.org) or [vhs](https://github.com/charmbracelet/vhs)
- Watch a movie with [mplayer](https://mplayerhq.hu/design7/dload.html) e.g. ```mplayer -vo caca big_buck_bunny_480p_stereo.ogg```
- Watch a YouTube video with [mpv](https://mpv.io/) + [libcaca](http://caca.zoy.org/wiki/libcaca) (alternative: `--vo=tct`): `mpv --quiet --vo=caca 'https://www.youtube.com/watch?v=dQw4w9WgXcQ'`. Check available outputs with `mpv --vo=help`; `caca` support depends on the build. Website playback also needs a supported, current `yt-dlp`/`youtube-dl` integration.
- Cast DLNA over CLI with [dlna-cast](https://github.com/link89/dlna-cast)

## Effects

- terminal text effects: <https://github.com/ChrisBuilds/terminaltexteffects>

## Database

- Postgres TUI: <https://github.com/achristmascarl/rainfrog>

## Other

- Weather: `curl --fail --show-error https://wttr.in` (<https://github.com/chubin/wttr.in>)
- jmespath: <https://github.com/jmespath/jmespath.terminal>
- Text-based desktop environment: <https://github.com/netxs-group/vtm>

Fun Stuff

| Tool       | Install                    | Use            |
|------------|----------------------------|----------------|
| certstream | Install `certstream` in an isolated Python environment | certstream |
| nba-go     | npm install -g nba-go (with a user-owned npm prefix; check legacy API compatibility) | nba-go game -T |
| Mapscii    | npm install -g mapscii     | mapscii        |
