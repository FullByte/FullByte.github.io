---
date: 2023-12-22
modified: 2023-12-22
description: This is my navi cheatsheet collection.
tags:
- Tech
- Tools
---

# Navi

| What          | Where |
|---------------|-------|
| Official Page | <https://github.com/denisidoro/navi> |
| Source        | <https://github.com/denisidoro/navi> |
| Documentation | <https://github.com/denisidoro/navi/tree/master/docs> |

This is my [navi](https://github.com/denisidoro/navi) cheatsheet collection.

Navi browses cheatsheets and can execute their commands. Upstream is in maintenance mode: bug fixes continue, but new features are not planned. Review trusted cheatsheets before using them; dynamic argument generators can run commands while browsing.

After installation, the collection belongs under the **cheatsheet directory**, not the configuration file path. `navi info cheats-path` reports the default cheatsheet directory, commonly `~/.local/share/navi/cheats` on Linux. Newer versions also expose `default-cheats-path`; check `navi info --help`. `config-path` refers to configuration, and `NAVI_PATH` or `cheats.paths` can override where sheets are loaded.

Type `navi`, or press `Ctrl+G` after enabling the matching shell widget.

![example](_navi-example.webp)

## Install Navi + This cheatsheet

The following steps install Navi, configure Bash/Zsh widgets and add this repository. Automatic updates are optional.

### Install Navi

On Debian/Ubuntu, install Git and fzf. Install a sufficiently recent stable Rust/Cargo toolchain using the [official Rust instructions](https://www.rust-lang.org/tools/install); distribution Cargo packages can be too old for current crate dependencies. No general OS upgrade is required for this:

```sh
sudo apt update
sudo apt -y install fzf git
rustc --version
cargo --version
cargo install --locked navi
```

### Update profile

If Cargo's bin directory is not already on `PATH`, edit your own profile with `nano ~/.profile` (not `sudo`) and add:

```sh
# Cargo
if [ -d "$HOME/.cargo/bin" ] ; then
  PATH="$HOME/.cargo/bin:$PATH"
fi
```

Open a new login shell or source your profile as appropriate. Interactive Bash/Zsh sessions must have this path too; add it to the appropriate shell startup file if that shell does not read `.profile`.

### Config bash

Edit your `.bashrc` with `nano ~/.bashrc` and add:

```sh
### NAVI ###
eval "$(navi widget bash)"
```

### Config zsh

Edit your `.zshrc` with `nano ~/.zshrc` and add:

```sh
### NAVI ###
eval "$(navi widget zsh)"
```

### Install Cheatsheet

Clone the collection once. If you configured custom cheatsheet paths, use one of those instead of the default:

``` bash
set -e
cheats_dir=$(navi info cheats-path)
cheats_repo="$cheats_dir/FullByte__navi-cheatsheet"
mkdir -p "$cheats_dir"
git clone "https://github.com/FullByte/navi-cheatsheet" "$cheats_repo"
```

To update an existing checkout, use `git -C "$cheats_repo" pull --ff-only` and review changes before using its commands. This refuses to create an unexpected merge when local history diverges.

For optional boot-time updates on Linux hosts with a running cron service, create a log directory and edit the existing user crontab rather than replacing it:

``` sh
mkdir -p "$HOME/.local/state"
crontab -e
```

Add this line **once**, replacing every path with your actual absolute path and checking the Git location with `command -v git`:

``` cron
@reboot /usr/bin/git -C "/home/YOUR_USER/.local/share/navi/cheats/FullByte__navi-cheatsheet" pull --ff-only >> "/home/YOUR_USER/.local/state/navi-cheats-update.log" 2>&1
```

Cron has a minimal environment; this avoids relying on Cargo's `PATH` or running `navi` during boot. Network access may not be ready, so inspect the log and update manually after failures. Automatic updates bring in unreviewed commands; enable them only for a repository you trust. `sleep 22` would not guarantee network readiness.
