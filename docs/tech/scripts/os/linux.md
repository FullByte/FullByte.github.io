---
date: 2023-12-22
modified: 2026-12-10
description: Linux permissions, Bash snippets, system administration, networking and command-line tools.
tags:
- Tech
- Scripting
---

# Linux

## Application Shortcuts

- System: `/usr/share/applications/`
- System: `/usr/local/share/applications/`
- Flatpak: `/var/lib/flatpak/exports/share/applications/`
- Snap: `/var/lib/snapd/desktop/applications/`
- Local: `~/.local/share/applications/`

## Permissions

Type `chmod xxx <filename>` to change permissions where `xxx` is the numerical code from the table below.

``` txt
Explanation of the codes: .      ...                 ...                 ...
                          (type) (user permissions)  (group permissions) (world permissions)
```

The first item can be `d` (a directory), `-` (a regular file) or `l` (a symbolic link).  
The following three triplets specify permissions for the `user`, `group` and `world` in that order.  
In each triplet, permissions can be `r` (read), `w` (write), `x` (execute) or `-` (not assigned).
Setting permissions can be done via numbers: `r=4`, `w=2`, `x=1` and `-=0`.  

| Setting      | Code | Use Case                                                                                                                                    |
|--------------|------|---------------------------------------------------------------------------------------------------------------------------------------------|
| `----------` | 000  | Locking even yourself out. Use `chmod` again, if this happens.                                                                              |
| `-r--------` | 400  | An auto-generated password file (e.g. `~/.google_authenticator`).                                                                           |
| `-rw-------` | 600  | Owner can read and write, everyone else has no access. `~/.history`, all the ssh keys in your `~/.ssh` folder.                              |
| `-rwx------` | 700  | Owner has full access, no one else has access. Your `~/.ssh` folder.                                                                        |
| `-r--r--r--` | 444  | A textfile, that others should see as well, but nobody should modify it.                                                                    |
| `dr-xr-xr-x` | 555  | A folder that others can list and enter, but cannot modify.                                                                                 |
| `-rw-r--r--` | 644  | Owner can read and write, everyone else can read.                                                                                           |
| `-rw-rw-rw-` | 666  | All users can read and write but not execute.                                                                                               |
| `-rwxr-xr-x` | 755  | Owner has full access, others can read and execute the file. Files and folders you want other people to *see*.                              |
| `-rwxrwxrwx` | 777  | No restriction, global WRX any user can do anything. Files and folders you want other people to *see and modify*. The most open permission. |

Permissions on directory have the following meaning:  
The read bit allows to list the files within the directory.  
The write bit allows to create, rename, or delete files within the directory, and modify the directory's attributes.  
The execute bit allows to enter the directory, and access files and directories inside.  

To view permissions as numerical code: `stat -c %a <filename>`.

### Special permission bits

- `s` in the owner's execute position means setuid (`u+s`). An executable runs with the file owner's effective user ID, subject to system restrictions. `passwd` is commonly setuid root so it can update protected password data.
- `s` in the group's execute position means setgid (`g+s`). For an executable, this sets the effective group ID. On a directory, new files inherit the directory's group, and new subdirectories inherit setgid. It does not force them to inherit the directory's owner.
- `t` in the others' execute position means the sticky bit (`+t`). On shared directories such as `/tmp`, it restricts deletion and renaming to the file owner, directory owner or a privileged process.
- Uppercase `S` or `T` means the special bit is set without the corresponding execute bit.

Directory execute permission allows traversal. Read permission allows listing names; accessing files inside also requires traversal permission.

## File System

- **/bin** Common programs, shared by the system, the system administrator and the users.
- **/boot** Boot files, boot loader (grub), kernels, vmlinuz
- **/dev** Contains references to system devices, files with special properties.
- **/etc** Important system config files.
- **/home** Home directories for system users.
- **/lib** Library files, includes files for all kinds of programs needed by the system and the users.
- **/lost+found** Files that were saved during failures are here.
- **/mnt** Standard mount point for external file systems.
- **/media** Mount point for external file systems (on some distros).
- **/net** Standard mount point for entire remote file systems – nfs.
- **/opt** Typically contains extra and third party software.
- **/proc** A virtual file system containing information about system resources.
- **/root** root users home dir.
- **/sbin** Programs for use by the system and the system administrator.
- **/tmp** Temporary space for use by the system, cleaned upon reboot.
- **/usr** Programs, libraries, documentation etc. for all user-related programs.
- **/var** Storage for all variable files and temporary files created by users, such as log files, mail queue, print spooler. Web servers, Databases etc.

### Interesting files and directories

Places that are worth a look if you are attempting to privilege escalate / perform post exploitation.

- **/etc/passwd** Contains local Linux users.
- **/etc/shadow** Contains local account password hashes.
- **/etc/group** Contains local account groups.
- **/etc/init.d/** Contains service init script – worth a look to see whats installed.
- **/etc/hostname** System hostname.
- **/etc/network/interfaces** Network interfaces.
- **/etc/resolv.conf** System DNS servers.
- **/etc/profile** System environment variables.
- **~/.ssh/** SSH keys.
- **~/.bash_history** Users bash history log.
- **/var/log/** Linux system log files are typically stored here.
- **/var/adm/** UNIX system log files are typically stored here.
- **/var/log/httpd/access.log** Apache access log file typical path.
- **/etc/fstab** File system mounts.

## Cron Jobs

### Examples

``` sh
Every Minute            * * * * *
Every Five Minutes      */5 * * * *
Every 10 Minutes        */10 * * * *
Every 15 Minutes        */15 * * * *
Every 30 Minutes        */30 * * * *
Every Hour              0 * * * *
Every Two Hours         0 */2 * * *
Every Six Hours         0 */6 * * *
Every 12 Hours          0 */12 * * *
During the Work Day     */5 9-17 * * *
Every day at Midnight   0 0 * * *
Odd ISO Week Sundays    0 0 * * 0 [ $((10#$(date +\%V) % 2)) -eq 1 ] && /path/to/command
First day, every Month  0 0 1 * *
January 1st at Midnight 0 0 1 1 *
```

Cron treats unescaped `%` characters in the command as newlines, so escape the one in `date +\%V`. The week-number example assumes Bash (`SHELL=/bin/bash` in the crontab) and is not an exact fortnightly schedule across year boundaries.

## Linux Tools

### Pimp Linux

#### Themes/GUI

- gnome extension: <https://github.com/Schneegans/Burn-My-Windows> or <https://extensions.gnome.org/extension/4679/burn-my-windows/>
- NeXTSTEP-like desktop environment for Linux: <https://github.com/trunkmaster/nextspace>
- 1995 Microsoft OS GUI for Linux: <https://github.com/grassmunk/Chicago95>
- I like and recommend [dracula theme](https://draculatheme.com/) if available for applications.

#### Virtualize, Emulate and Port

- DOS for Linux: <https://github.com/dosemu2/dosemu2>
- Wine for Windows applications on Linux: <https://www.winehq.org/>

### Alternatives

| original     | alternative                                                                                                                                                                                                                                                                                                                          |
|--------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ack          | [ag](https://github.com/ggreer/the_silver_searcher)                                                                                                                                                                                                                                                                                  |
| cat          | [bat](https://github.com/sharkdp/bat)                                                                                                                                                                                                                                                                                                |
| cd           | [zoxide](https://github.com/ajeetdsouza/zoxide)                                                                                                                                                                                                                                                                                      |
| curl         | [curlie](https://github.com/rs/curlie)                                                                                                                                                                                                                                                                                               |
| curl         | [curlx](https://github.com/shivkanthb/curlx)                                                                                                                                                                                                                                                                                         |
| cut          | [choose](https://github.com/theryangeary/choose)                                                                                                                                                                                                                                                                                     |
| diff         | git + [diff-so-fancy](https://github.com/so-fancy/diff-so-fancy), [delta](https://github.com/dandavison/delta), [diffoscope](https://diffoscope.org/), [icdiff](https://github.com/jeffkaufman/icdiff)                                                                                                                               |
| dig          | [dog](https://github.com/ogham/dog)                                                                                                                                                                                                                                                                                                  |
| du           | [duf](https://github.com/muesli/duf), [dust](https://github.com/bootandy/dust), [space-hogs](https://www.npmjs.com/package/space-hogs)                                                                                                                                                                                               |
| find         | [fd](https://github.com/sharkdp/fd)                                                                                                                                                                                                                                                                                                  |
| grep         | [ripgrep](https://github.com/BurntSushi/ripgrep), [ugrep](https://github.com/Genivia/ugrep), [sift](https://github.com/svent/sift), [fselect](https://github.com/jhspetersson/fselect)                                                                                                                                               |
| history      | [mcfly](https://github.com/cantino/mcfly)                                                                                                                                                                                                                                                                                            |
| locate       | [plocate](https://git.sesse.net/?p=plocate)                                                                                                                                                                                                                                                                                          |
| ls           | [eza](https://github.com/eza-community/eza), [lsd](https://github.com/lsd-rs/lsd) |
| man          | [tldr](https://github.com/tldr-pages/tldr), [cheat](https://github.com/cheat/cheat) |
| ping         | [gping](https://github.com/orf/gping), [prettyping](https://github.com/denilsonsa/prettyping)                                                                                                                                                                                                                                        |
| ps           | [procs](https://github.com/dalance/procs)                                                                                                                                                                                                                                                                                            |
| sed          | [sd](https://github.com/chmln/sd)                                                                                                                                                                                                                                                                                                    |
| top          | [btop](https://github.com/aristocratos/btop), [gtop](https://github.com/aksakalli/gtop), [htop](https://github.com/htop-dev/htop/), [tiptop](https://github.com/nschloe/tiptop), [bottom](https://github.com/ClementTsang/bottom), [glances](https://github.com/nicolargo/glances), [bpytop](https://github.com/aristocratos/bpytop) |
| tree         | [broot](https://github.com/Canop/broot)                                                                                                                                                                                                                                                                                              |
| sort \| uniq | [huniq](https://github.com/koraa/huniq)                                                                                                                                                                                                                                                                                              |

[progress](https://github.com/Xfennec/progress) monitors the progress of supported coreutils commands. These tools are alternatives in workflow, not necessarily drop-in replacements. `duf` reports filesystem capacity like `df`, while `dust` summarizes directory usage like `du`.

### JSON

- view json with [fx](https://github.com/antonmedv/fx)
- [jq](https://github.com/stedolan/jq) is a JSON processor

### Other

- [bandwhich](https://github.com/imsnif/bandwhich) is a terminal bandwidth utilization tool
- [bmon](https://github.com/tgraf/bmon) is a bandwidth monitor and rate estimator.
- [pv](https://www.ivarch.com/programs/pv.shtml) is a terminal-based tool for monitoring the progress of data through a pipeline.
- [colorls](https://github.com/athityakumar/colorls) beautifies the terminal's ls command, with color and font-awesome icons.
- [fuck](https://github.com/nvbn/thefuck) correct previously failed command inputs.
- [fzf](https://github.com/junegunn/fzf) is a command-line fuzzy finder.
- [hexyl](https://github.com/sharkdp/hexyl) is a hex viewer.
- [httpie](https://github.com/httpie/httpie) is a command-line HTTP client for the API era.
- [hyperfine](https://github.com/sharkdp/hyperfine) is a command-line benchmarking tool.
- [loop](https://github.com/Miserlou/Loop) is UNIX's missing `loop` command.
- [nnn](https://github.com/jarun/nnn) is a commandline file manager.
- [pathpicker](https://github.com/facebook/PathPicker) (fpp) accepts a wide range of input and presents you with a nice UI to select which files you're interested in.  
- [starship](https://github.com/starship/starship) creates a customizable prompt for any shell.
- [tokei](https://github.com/XAMPPRocky/tokei) counts your code quickly and presents stats.
- [viu](https://github.com/atanunq/viu) allows you to view images in the terminal.
- [watchexec](https://github.com/watchexec/watchexec) executes commands in response to file modifications.
- [xh](https://github.com/ducaale/xh) is a tool for sending HTTP requests.

### Apps

- Mail: <https://www.claws-mail.org>

## Bash

``` txt
             _._
         _.-'   '-._
     _.-'           '-._
 _.-'                   '-._
|                        _,-|
|                    _,-'+++|
|                _,-'+++++++|
|             ,-'+++++++++++|
|             |++++ ++++++++|
|             |+++   +++++++|
|             |++  +++++++++|
|             |++++  +++**++|
|             |++   ++**++++|
'-,_          |+++ ++++++_,-'
    '-,_      |++++++_,-'
        '-,_  |++_,-'
            '-|-'
```

These examples target Bash and GNU command-line tools on Linux. Package-management examples using `apt` are specific to Debian-based distributions; `do-release-upgrade` is Ubuntu-specific. Some commands require additional packages or administrator privileges.

Some great helpers:

- Understand commands: <https://explainshell.com/>
- ShellCheck gives warnings and suggestions for bash/sh shell scripts: <https://github.com/koalaman/shellcheck>
- Cheat sheets: <http://cht.sh/>

### Basics

Random basics

- Show all files: ```ls -halt```
- List installed packages (Debian/Ubuntu): ```apt list --installed```
- Update and upgrade (Debian/Ubuntu): ```sudo apt update && sudo apt full-upgrade && sudo apt autoremove```
- Upgrade to a newer Ubuntu release: ```sudo do-release-upgrade```
- Check who is online: ```w```
- Show all system users: ```cut -d: -f1 /etc/passwd```
- Save to file: ```ls -halt > result.txt```
- Append to file: ```echo "add this" >> existing-file.txt```
- Discard error output: ```grep "stuff" file.txt 2> /dev/null```
- Change owner of file or dir: ```chown user:group blah```
- Change owner recursively for a directory and its contents: ```chown -R user:group blah```
- Change file / dir permissions: ```chmod 600 file```
- List all open ports: ```netstat -atun```

Chain commands:

- Pipe the output of command1 to command2: ```<command1> | <command2>```
- Execute command2 after command1: ```<command1> ; <command2>```
- Execute command2 if command1 succeded: ```<command1> && <command2>```
- Redirect errors of command1 to file1: ```<command1> 2> <file1>```
- Redirect standard and error output of command1 to file1 ```<command1> &> <file1>```

Cursor

| Command | Description                         |
|---------|-------------------------------------|
| Ctrl+A  | Jump to beginning.                  |
| Ctrl+E  | Jump to end.                        |
| Ctrl+W  | Delete one word left of the cursor. |
| Ctrl+U  | Delete back to the beginning of the line. |
| Ctrl+Y  | Paste back what you just deleted.   |

### Script Snippets

``` txt
              ___       ___        ___
             ####      ####       ####
            ####      ####       ####
      _____####______####___    ####
     #######################   ####
    #######################   ####
        ####      ####       ####
       ####      ####       ####
  ____####______####____   ####
 #######################  ####
#######################  ___
   ####      ####       ####
  ####      ####       ####
 ####      ####       ####
```

Encoding

- Base64: ```echo -n '12345678:abcdefg' | base64```

Gzip

- Backup: ```tar -cf archive-1.tar "dir-with-content"```
- Compress: ```gzip -9 -f -k archive-1.tar```
- Extract: ```gzip -d -f -k archive-1.tar.gz```

Replace string

``` sh
find . -type f -exec sed -i 's/STRING GOES HERE/REPLACEMENT HERE/g' {} +
find . -type f -exec sed -i 's|Click \[here\](/here/)!|Click HERE!|g' {} +
```

Infinite loop one-liner

``` sh
while true; do echo 'Inside the loop'; sleep 5; done
```

Repeat a key every second

``` sh
while true; do xdotool key F5; sleep 1; done
```

Check if root

``` sh
if [ "$EUID" -ne 0 ]; then
    echo "You need to run this script as root"
    exit 1
fi
```

Check path

``` sh
if [ "$PWD" != "$HOME" ]; then
    echo "You need to run this script from your home directory $HOME"
    exit 1
fi
```

Check virtualization platform (openvz)

``` sh
if [ "$(systemd-detect-virt)" == "openvz" ]; then
    echo "OpenVZ is not supported"
    exit
fi
```

Check virtualization platform (lxc)

``` sh
if [ "$(systemd-detect-virt)" == "lxc" ]; then
    echo "LXC is not supported."
    exit
fi
```

#### Bash profiling

Execute these lines in a shell, or put them at the top of your bash script:

``` sh
set -x
PS4='+ $EPOCHREALTIME ($LINENO) '
```

Now, every time you execute a command or script, you will see a timestamp, line number, and command/script executed.

``` sh
export A=1
# + 1608294433.986333 (3) export A=1
# + 1608294433.986378 (3) A=1

export B=2
# + 1608294439.100780 (4) export B=2
# + 1608294439.100807 (4) B=2

[ "$A" == "$B" ] && echo 'Equal' || echo 'Not Equal' && false
# + 1608294491.748071 (5) '[' 1 == 2 ']'
# + 1608294491.748115 (5) echo 'Not Equal'
# Not Equal
# + 1608294491.748200 (5) false
```

### bashrc

Paste these function in the ~/.bashrc file.

Make a new folder and cd into it

- Usage: mkcd name1
- Code: ```mkcd() { mkdir -p -- "$1" && cd -- "$1"; }```

Alias

- Count files in directory: ```alias fcount='ls -1 | wc -l'```
- Disable "Save workspace" promt when closing R: ```alias R='R --no-save'```
- Tweak df: ```alias df='df -h'```
- Tweak du: ```alias du='du -h'```
- Weather function: ```wetter() { curl "https://wttr.in/${1:-hannover}"; }```
- Using eza instead of ls (install `eza` first)

    ``` sh
    alias l='eza'
    alias la='eza -a'
    alias ll='eza -lah'
    alias ls='eza --color=auto'
    ```

- Finding out which linux you are using: ```uname -m && cat /etc/*release```
- Bulk renaming of files: ```rename 's/ch0/ch/gi' *.tiff```
- Read markdown in terminal (Example: ```markdown README.md```)

    ``` sh
    markdown () {
       pandoc "$1" | lynx -stdin
    }
    ```

#### last 10 commands that ran in the current directory

Add this function to your `.bashrc`

``` sh title=".bashrc"
function addhistory() {
    echo "${1%%$'\n'}|${PWD}   " >> ~/.history_ext
}
```

Create file e.g. `folderhistory` with the content below and add it to your `$PATH`

``` sh title="folderhistory"
grep -v "folderhistory" ~/.history_ext | grep -a --color=never "${PWD}   " | cut -f1 -d"|" | tail
```

Source: <https://github.com/natethinks/jog>

### System Information

Get system details

- Get all environment variables: ```printenv```
- Get all configuration variables: ```getconf -a```
- Show ports/connections open: ```lsof```
- Get ubuntu version: ```lsb_release -r```
- Free disk space: ```df -h```

System Performance Check

- ```uptime```
- ```dmesg | tail```
- ```vmstat 1```
- ```mpstat -P ALL 1```
- ```pidstat 1```
- ```iostat -xz 1```
- ```free -m```
- ```sar -n DEV 1```
- ```sar -n TCP,ETCP 1```
- ```top```

History

Press `Ctrl+R` to search through your history using auto-complete. Press `Ctrl+R` again and it will cycle though the other auto-completion options. Press `Enter` and the command will execute. Press `←`,`→` to edit commands.

History settings apply to Bash, not all Linux shells. `HISTSIZE` controls the in-memory list and `HISTFILESIZE` controls the saved file. Changes appended to `.bashrc` take effect in a new shell or after sourcing it. Clearing history is destructive and does not remove audit logs or copies held by other sessions.

- Location of history file: ```echo $HISTFILE```
- Clear the history of current shell: ```history -c```
- Overwrite the history file with the current shell's history: ```history -w``` (pipes run history builtins in separate subshells)
- Delete first 15 entries: ```for i in {1..15}; do history -d 1; done```
- Clear history completely: ```ln -sf /dev/null ~/.bash_history && history -c && exit```
- `sudo echo ... >> /etc/profile` does not elevate the redirection. Review system-wide shell configuration separately rather than assuming this command changes it.
- Disable history for user "0xfab1": ```echo "unset HISTFILE" >> /home/0xfab1/.bash_profile```
- Set the maximum number of history lines stored in the file: ```echo "HISTFILESIZE=1000" >> ~/.bashrc```
- Set the maximum number of commands kept in the current shell's history: ```echo "HISTSIZE=1000" >> ~/.bashrc```
- Top commands used: ```history | awk 'BEGIN {FS="[ \t]+|\\|"} {print $3}' | sort | uniq -c | sort -nr```
- Commands only used once: ```history | awk 'BEGIN {FS="[ \t]+|\\|"} {print $3}' | sort | uniq -c | sort -n | grep ' 1 '```

More...

- List open file descriptors (-i flag for network interfaces): ```lsof -i :8080```
- Stream current disk, network and CPU activity: ```dstat -a``` (legacy tool; alternatives include `vmstat 1`, `iostat -xz 1` and `sar -n DEV 1`)
- Trace system calls of a program: ```strace -f -e <syscall> <cmd>```
- Print currently active processes: ```ps aux | head -n20```
- Visualize process forks: ```pstree```
- Show size on disk for directories and their contents: ```du -ha```
- List currently open Internet/UNIX sockets and related information```netstat | head -n20```
- Find hostname for a remote IP address: ```nslookup <IP address>```
- Current installed version: ```cat /etc/issue```
- Kernel information: ```uname -a```
- OS information: ```lsb_release -a```
- Device Information: ```lspci -v```
- Check the hostname of your machine: ```hostname```
- Shows last logged in users: ```last```
- Shows currently logged in user and groups for the user: ```id```
- List users on Linux: ```getent passwd```
- Show mounted drives: ```mount```
- Shows running kernel version: ```uname -ar```
- Show bash history, commands the user has entered previously: ```history```

### Disk Stuff

**DD:** low-level data dumping utility

- burning an ISO image to USB stick is just one command away: ```sudo dd if=ubuntu-18.04.1-desktop-amd64.iso of=/dev/sdb bs=1M```
- hard wipe a disk: ```sudo dd if=/dev/zero of=/dev/sda```

**DU:** Disk usage command is used for quickly estimating the drive space used in a folder or partition

- Show files and sort by size: ```/data/java$ du -sh * | sort -h```

**DF:** Used for estimating disk space but for the entire disk rather than a directory or folder.

- show which partition is how much full: ```df -h```

### MORE STUFF

- Execute a command and report statistics about how long it took: ```time <cmd>```
- Send a process in current tty into background and back to foreground: ```CTRL + z ; bg; jobs; fg```
- Change Default Shell For A User: ```chsh -s /usr/bin/zsh username```
- Make and change to a new directory: ```mkdir -p new_dir && cd new_dir```
- Configure your server timezone (Debian/Ubuntu): ```sudo dpkg-reconfigure tzdata```
- Review processes listening on TCP port 3000: ```sudo lsof -nP -iTCP:3000 -sTCP:LISTEN```; terminate a confirmed process with ```sudo kill PID```
- See if the http status of the request changes: ```watch -d curl -LIs localhost:3000```
- Update access and modify time: ```touch README.md```
- Update access time: ```touch -a README.md```
- Update modify time: ```touch -m README.md```
- Show the size of files and directories, including hidden entries: ```find . -mindepth 1 -maxdepth 1 -exec du -sh -- {} +```
- Saying Yes: ```yes | rm -r ~/some/dir```
- Show disk usage for the current directory, largest first: ```du -h | sort -hr```

### VIM

To make a default Vim installation more useful, type the following 5 lines into its .vimrc file:

``` sh
set hls ic is nu noswf
```

### Screen

| Command               | Description                                                                               |
|-----------------------|-------------------------------------------------------------------------------------------|
| screen                | Create a new session.                                                                     |
| Ctrl+A, D             | Detach from current screen session.                                                       |
| Ctrl+D                | End current session. Similart to `exit`.                                                  |
| screen -r             | Reattach to session.                                                                      |
| screen -ls            | List all sessions.                                                                        |
| screen -S `<name>` -L | Create a new screen session `<name>` with logging enabled.                                |
| screen -r `<name>`    | Reattach to session with `<name>` if there are multiple ones.                             |
| screen -rx `<name>`   | Attach to session that is already attached.                                               |
| Ctrl+A, Esc           | Enter scroll mode. Use ↑ and ↓ or Pg Up and Pg Dn to scroll. Hit Esc to exit scroll mode. |

### tmux

create a new tmux session

``` sh
tmux
```

or create a new session with a name e.g. "SessionName"

``` sh
tmux new-session -s SessionName
```

Use these commands to navigate between windows:

- Press Ctrl+B, then N for the next window.
- Press Ctrl+B, then C to create a new window.

Join a tmux session (e.g. from a different device or user)

``` sh
tmux attach
```

or be specific:

``` sh
tmux attach-session -t SessionName
```

Kill first window (0):

``` sh
tmux kill-window -t 0
```

Kill a session:

``` sh
tmux kill-session
```

### Work with a file

- Cat A File With Line Numbers: ```cat -n file```
- Line count in a file: ```wc -l <file>```
- Count unique words in a file: ```cat file.txt | xargs -n1 | sort | uniq -c```
- Display contents of a zipped text file: ```zcat <file.gz>```
- Copy a remote file to the current directory: ```scp user@remote_host:/path/to/file .```
- Copy a local file to a remote directory: ```scp file.txt user@remote_host:/path/to/directory/```
- List file metadata (GNU/Linux): ```stat README.md``` (`stat -x` is a macOS/BSD option)
- Overwrite and remove a file: ```shred -uvz -n 5 README.md``` (not reliable on SSDs, copy-on-write filesystems, snapshots or backups)
- Securely Remove Files after rm was used: ```sfill -lvz /home```
- Copy file contents to the clipboard: ```wl-copy < some-file.txt``` (Wayland, `wl-clipboard`) or ```xclip -selection clipboard < some-file.txt``` (X11, `xclip`); `pbcopy` is macOS-only
- Exclude A Directory With Find: ```find . -type f -not -path './.git/*' -ctime -10```
- File Type Info With File: ```file data.txt```
- Find Newer Files than this file: ```find blog -name '*.md' -newer blog/first-post.md```
- Get The Unix Timestamp: ```date +%s```
- Hexdump A Compiled File: ```cat Hello.class | hexdump -C```
- Grep For Files Without A Match: ```grep -L "foobar" ./*```
- Grep For Files With Multiple Matches: ```grep -rl "match1" src/css | xargs grep -l "match2"```
- Insert "new entry" before line 13: ```sed -i '13i new entry' file.txt```
- Remove lines with fewer than 6 characters: ```sed -E '/^.{0,5}$/d' input.txt > output.txt```
- Sort alphabetically and remove duplicate lines: ```LC_ALL=C sort -u -o output.txt input.txt```

### Validate

These filters read one value per line from standard input. Anchored patterns check the whole line. Format checks do not prove that an address, account, card or identifier exists.

- IPv4 address (no leading-zero octets): ```grep -E '^((25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])$'```
- IPv4 CIDR (allows host bits): ```grep -E '^((25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])/(3[0-2]|[12][0-9]|[0-9])$'```
- Hostname format (ASCII labels, at most 63 characters per label): ```grep -E '^([A-Za-z0-9]([A-Za-z0-9-]{0,61}[A-Za-z0-9])?\.)*[A-Za-z0-9]([A-Za-z0-9-]{0,61}[A-Za-z0-9])?\.?$'``` (also enforce the overall DNS length limit)
- Escape special characters for a literal extended regex: ```sed 's/[][\\.^$*+?(){}|]/\\&/g'``` (a `sed` replacement string requires different escaping)
- Base64 structure: ```grep -E '^([A-Za-z0-9+/]{4})*([A-Za-z0-9+/]{2}==|[A-Za-z0-9+/]{3}=)?$'``` (does not check canonical padding bits)
- Payment card number shape: ```grep -E '^[0-9]{13,19}$'``` (issuer rules and a Luhn check are also required)
- Simple email address format: ```grep -E '^[A-Za-z0-9._%+-]+@[A-Za-z0-9]([A-Za-z0-9-]*[A-Za-z0-9])?(\.[A-Za-z0-9]([A-Za-z0-9-]*[A-Za-z0-9])?)+$'``` (not complete RFC validation)
- Everything before the first comma: ```cut -d, -f1```
- Linux filename component: ```grep -E '^[^/]+$'``` (also reject `.` and `..`; Linux filenames cannot contain NUL)
- MD5 hex digest: ```grep -E '^[a-fA-F0-9]{32}$'```
- SHA1 hex digest: ```grep -E '^[a-fA-F0-9]{40}$'```
- SHA256 hex digest: ```grep -E '^[a-fA-F0-9]{64}$'```
- SHA512 hex digest: ```grep -E '^[a-fA-F0-9]{128}$'```
- Three- or six-digit hex color: ```grep -E '^#?([a-fA-F0-9]{6}|[a-fA-F0-9]{3})$'```
- North American phone number shape: ```grep -E '^(\+1[ .-]?)?(\([0-9]{3}\)|[0-9]{3})[ .-]?[0-9]{3}[ .-]?[0-9]{4}$'```
- MAC address (consistent separator): ```grep -E '^([0-9A-Fa-f]{2}:){5}[0-9A-Fa-f]{2}$|^([0-9A-Fa-f]{2}-){5}[0-9A-Fa-f]{2}$'```
- Extract HTTP(S) URL candidates: ```grep -Eo "https?://[^[:space:]<>\"']+"``` (use a URL parser for validation)
- US Social Security Number format: ```grep -P '^(?!000|666|9[0-9]{2})[0-9]{3}-(?!00)[0-9]{2}-(?!0000)[0-9]{4}$'``` (`-P` requires PCRE support in GNU grep; this does not verify issuance)

Use an IP parser rather than a long regex for IPv6, compressed addresses and CIDR ranges. With Python 3 installed, these commands validate one argument, print the parsed value, and exit with an error for invalid input:

``` sh
python3 -c 'import ipaddress, sys; print(ipaddress.IPv6Address(sys.argv[1]))' '2001:db8::1'
python3 -c 'import ipaddress, sys; print(ipaddress.IPv6Network(sys.argv[1], strict=False))' '2001:db8::1/64'
```

`strict=False` accepts host bits and normalizes the network; use `strict=True` to require an exact network address.

### Network Stuff

- List wireless interfaces and their types: ```iw dev``` (look for `type monitor`)
- Show the connected access point: ```iw dev wlan0 link``` (replace `wlan0` with your interface)
- Probe the IPv6 all-nodes multicast group on your local network: ```ping -6 -c 2 -I eth0 -w 3 ff02::1``` (replace `eth0`; not all devices respond)
- Show listening TCP/UDP ports and process IDs: ```sudo ss -tulpn```
- Watch TCP, UDP open ports in real time with socket summary: ```watch ss -stplu```
- Show established connections: ```lsof -i```
- Change MAC address: ```macchanger -m MACADDR INTR```
- Change a MAC address temporarily: ```sudo ip link set dev eth0 down && sudo ip link set dev eth0 address MACADDR && sudo ip link set dev eth0 up``` (replace placeholders; this interrupts the connection)
- Query a remote NetBIOS name: ```nmblookup -A 192.0.2.1``` (Samba tools; `nbtstat` is Windows-only)
- `tcpkill` attempts to reset matching TCP connections; it is not a persistent firewall rule and does not block UDP.
- Enable IPv4 forwarding temporarily: ```sudo sysctl -w net.ipv4.ip_forward=1```
- On systemd-resolved systems, set DNS temporarily: ```sudo resolvectl dns eth0 1.1.1.1``` (replace `eth0`; configure persistent DNS in your network manager rather than overwriting managed `/etc/resolv.conf`)
- Nmap scan every interface that is assigned an IP: ```ifconfig -a | grep -Po '\b(?!255)(?:\d{1,3}\.){3}(?!255)\d{1,3}\b' | xargs nmap -A -p0-```
- Extract your external IP address using dig: ```dig +short myip.opendns.com @resolver1.opendns.com```

#### DNS

Simple DNS performance check:

``` sh
TIMEFORMAT=%R && (time dig @8.8.8.8 0xfab1.net) 2>&1 > /dev/null
```

Simple DNS performance check with loop through DNS list "dns.txt"

``` sh
for dns in `cat dns.txt`; do echo -n $dns: && TIMEFORMAT=%R && (time dig @$dns 0xfab1.net) 2>&1 > /dev/null; done
```

dns.txt could look like this:

``` txt title="dns.txt"
1.1.1.1
8.8.8.8
9.9.9.9
```

Loop through DNS list and check website 10x

``` sh
TIMEFORMAT=%R && for dns in `cat dns.txt`; do (for i in {1..10}; do (echo -n $dns: && (time dig @$dns 0xfab1.net) 2>&1 > /dev/null); done); done
```

### Fun Stuff

Entertaining nonsense:

- Loop Train: ```for i in {1..10}; do sl; done```

Alternatives for `tree` command:

-```ls -R | grep ":$" | sed -e 's/:$//' -e 's/[^-][^\/]*\//──/g' -e 's/─/├/' -e '$s/├/└/'```
-```find . -not -path '*/\.*' | python -c "import sys as s;s.a=[];[setattr(s,'a',list(filter(lambda p: c.startswith(p+'/'),s.a)))or (s.stdout.write('  '*len(s.a)+c[len(s.a[-1])+1 if s.a else 0:])or True) and s.a.append(c[:-1]) for c in s.stdin]"```

If you don't have `tree` maybe create an as such: `alias tree='command from above here'`

Display all terminal colors

``` sh
for x in {0..8}; do 
    for i in {30..37}; do 
        for a in {40..47}; do 
            echo -ne "\e[$x;$i;$a""m\\\e[$x;$i;$a""m\e[0;37;40m "
        done
        echo
    done
done
echo ""
```

[Langton's ant](https://en.wikipedia.org/wiki/Langton%27s_ant) simulation

``` sh
echo -ne "\033#8";X=`tput cols`;Y=`tput lines`;((a=$X/2));((b=$Y/2));d=1;while case $d in 0)((a=a<2?X:a-1));;1)((b=b<2?Y:b-1));;2)((a=a==X?1:a+1));;3)((b=b==Y?1:b+1));; esac;do ((c=b+a*X));v=${k[c]:- };[ $v. = @. ]&&{((d=d>2?0:d+1));k[c]="";}||{(( d=d<1?3:d-1));k[c]=@;};echo -ne "\033[$b;${a}H$v";done
```

### Other Stuff

- Reboot: ```init 6```
- Compile C code: ```gcc -Wall -Wextra -o output input.c```
- Compile a 32-bit binary on 64-bit Linux: ```gcc -m32 -o output input.c``` (requires multilib toolchain and libraries)
- Bash uses `HISTFILE`, not `HISTORYFILE`, for its history-file path.
- Connect to an RDP server from Linux: ```xfreerdp /v:192.0.2.1 /u:username``` (FreeRDP; some distributions name the binary `xfreerdp3`)
- Kill current session: ```kill -9 $$```
- Clear bash history: ```cat /dev/null > ~/.bash_history```
- Multiplication table: ```for i in {1..12}; do for j in $(seq 1 "$i"); do printf '%s x %s = %s\t' "$i" "$j" "$((i*j))"; done; echo; done```
