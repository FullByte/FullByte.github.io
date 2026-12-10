---
date: 2023-12-22
modified: 2023-12-22
description: ASCII-style games, terminal animations, text generators, and a GIF-to-ASCII web player.
tags:
- Tech
- Art
---

# ASCII

This is a collection of cool programs that display or create ASCII-style art. Some also use ANSI colors or Unicode characters, and not every game runs inside a terminal. The package-installation examples below target Debian/Ubuntu.

A great source for CLI/TUI ASCII demos is <https://asciinema.org>.

## Games

### Dwarf Fortress

<http://www.bay12games.com/dwarves/>

### ASCII Portal

<https://github.com/cymonsgames/ASCIIpOrtal>

### Cataclysm: Dark Days Ahead

<https://cataclysmdda.org/>

### Ascii Sector

<https://www.asciisector.net/>

### Ascii Patrol

<http://ascii-patrol.com/>

### Terminal Dungeon

[Terminal Dungeon](https://github.com/salt-die/terminal_dungeon) is a Doom-inspired raycasting demo rendered in a terminal.

### The Command Line Murders

There's been a murder in Terminal City, and TCPD needs your help... [The Command Line Murders](https://github.com/veltman/clmystery) is a detective puzzle solved by inspecting text files with command-line tools.

### awk-raycaster

[AWK-raycaster](https://github.com/TheMozg/awk-raycaster) is a pseudo-3D shooter written completely in gawk using raycasting technique.

Clone a copy and run it with GNU awk 4.0 or newer:

```sh
gawk -f awkaster.awk
```

The default view needs at least 128 terminal columns. WASD moves, J/L turns, Space shoots, and X activates the exit elevator.

![awk-raycaster](_awk-raycaster.webp)

## Fun

### asciiquarium

View asciiquarium using curl with [asciiquarium.live](https://github.com/kilimnik/asciiquarium.live)

``` sh
curl asciiquarium.live
```

To run asciiquarium locally, you need Perl, its Curses bindings, and `Term::Animation`.

Install Perl, Make, and the Curses bindings:

``` sh
sudo apt-get install perl make libcurses-perl
```

Download and install [Term-Animation](_term-animation-2.6.tar.gz) in a new temporary build directory:

``` sh
workdir=$(mktemp -d)
cd "$workdir"
curl --fail --location --remote-name https://cpan.metacpan.org/authors/id/K/KB/KBAUCOM/Term-Animation-2.6.tar.gz
tar -xzf Term-Animation-2.6.tar.gz
(cd Term-Animation-2.6 && perl Makefile.PL && make && make test && sudo make install)
```

Download [asciiquarium](_asciiquarium.tar.gz) in the same build directory:

``` sh
cd "$workdir"
curl --fail --location --remote-name https://robobunny.com/projects/asciiquarium/asciiquarium.tar.gz
tar -xzf asciiquarium.tar.gz
sudo install -m 0755 asciiquarium_1.1/asciiquarium /usr/local/bin/asciiquarium
```

Run asciiquarium

``` sh
asciiquarium
```

Press Q to quit, P to pause, or R to redraw.

[![asciiquarium.webp](_asciiquarium.webp)](_asciiquarium.mkv)

### Matrix

There are many Matrix screensavers; some work in the console.

The one I use is cmatrix:

- Install: ```sudo apt install cmatrix```
- Usage: ```cmatrix```

But there are plenty more:

- [fakesteak](https://github.com/domsson/fakesteak): ```fakesteak -d 15```
- [cmatrix](https://github.com/abishekvashok/cmatrix) ```cmatrix -b -u 10```
- [tmatrix](https://github.com/M4444/TMatrix) ```tmatrix -g 30,70 -f 1,1 -c default```
- [cxxmatrix](https://github.com/akinomyoga/cxxmatrix) ```cxxmatrix -s rain-forever --frame-rate=10 --error-rate=0.1```
- [unimatrix](https://github.com/will8211/unimatrix) ```unimatrix -s 90 -l=o -f```

Fakesteak example:

![matrix](_matrix.webp)

### paclear

paclear is a clear command with PAC-MAN animation

![paclear](_paclear-demo-color.gif)

### cBonsai

- Source: <https://gitlab.com/jallbrit/cbonsai>
- Install: ```sudo apt install cbonsai```
- Usage: ```cbonsai -l -i -L 64 -m 0xfab1.net```

cBonsai example:

![cbonsai](_cbonsai.webp)

### a Fire

- Install ```sudo apt install libaa-bin```
- Use aafire ```aafire```

### BB

- Install ```sudo apt install bb```
- Use BB ```bb```

Watch this video to see what it does without running it: <https://www.youtube.com/watch?v=9ukhOAUseKY>

### lolcat

Use lolcat to color ordinary text output. Animations that write text to stdout can also be piped through it; full-screen programs such as `aafire` use their own display backend, so `aafire | lolcat` is not an equivalent way to color them.

- Link: <https://github.com/busyloop/lolcat>
- Install: ```sudo apt install lolcat```
- Use lolcat: ```fortune | cowthink | lolcat```

![lolcat-fortune-cow.png](_lolcat-fortune-cow.webp)

Another cool idea is to use it for successful tests or builds:

- Store ASCII art ([pikachu.tp](_pikachu.tp)) in a folder (~/important/)
- Set alias: ```alias success-message='lolcat -a -s 40 -d 2 ~/important/pikachu.tp'```
- Usage: ```do_tests && success-message```

![pikachu.png](_pikachu.webp)

It is also possible to combine lolcat with neofetch and pv: ```neofetch | pv -qL 666 | lolcat```. Neofetch is archived; this remains a historical example. [Fastfetch](https://github.com/fastfetch-cli/fastfetch) is a maintained alternative for system-information displays.

### Sneakers decryption no-more-secrets

[No-more-secrets](https://github.com/bartobri/no-more-secrets) is a command line tool that recreates the famous data decryption effect seen in the 1992 movie Sneakers.

![no-more-secrets](_no-more-secrets.gif)

### nyancat

- Link: <https://github.com/klange/nyancat>
- Build and run: ```git clone https://github.com/klange/nyancat && cd nyancat && make && ./src/nyancat```
- Telnet output mode: ```nyancat -t```. This is the command an inetd/xinetd/systemd service runs for a connected client; it does not open a listening socket by itself. Debian/Ubuntu also provide a `nyancat-server` package for service setup.

Download [nyancat.json](_nyancat.json) or view below:

<script id="asciicast-23012" src="https://asciinema.org/a/23012.js" async></script>

### Steam Locomotive (sl)

- Install ```sudo apt install sl```
- Use ```sl```
- Download [sl.cast](_sl.cast) or view below:

<script id="asciicast-234381" src="https://asciinema.org/a/234381.js" async></script>

### Cowsay and Cowthink

- Install ```sudo apt install cowsay```
- Use cowsay ```cowsay 0xfab1.net```

output "cowsay 0xfab1.net"

``` txt
____________
< 0xfab1.net >
------------
        \   ^__^
        \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||
```

- Use cowthink (e.g. pipe it a fortune cookie) ```fortune | cowthink```

output "fortune | cowthink"

``` txt
________________________________________
( You will attract cultured and artistic )
( people to your home.                   )
----------------------------------------
        o   ^__^
        o  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||
```

A new implementation of cowsay written in go: [Neo-cowsay](https://github.com/Code-Hex/Neo-cowsay)

## Tools

### jp2a

Convert images to ASCII art with jp2a.

- Install: ```sudo apt install jp2a```
- Usage: ```jp2a --output=ascii.txt --colors input.jpg```
- Download Example [input](_ascii_jp2a_input.webp) and [output](_ascii_jp2a_output.txt)

`--colors` includes ANSI color sequences in the output; omit it for plain text. WebP support depends on the jp2a version/build. For the supplied WebP image, converting to JPEG also works with older versions. With ImageMagick 7:

```sh
magick _ascii_jp2a_input.webp input.jpg
jp2a --output=ascii.txt --colors input.jpg
```

On Debian/Ubuntu with ImageMagick 6, the conversion command is `convert _ascii_jp2a_input.webp input.jpg`.

Example:

![ascii-0xfab1net](_ascii-0xfab1net.webp)

### Nurses 2 / batgrl

[nurses_2](https://github.com/salt-die/nurses_2) was a widget- and async-centric terminal graphics library, now renamed [batgrl](https://github.com/salt-die/batgrl). The original [example video](https://www.youtube.com/watch?v=LLI6ANQ6MH4) remains a useful historical demonstration.

### Befunge

[Befunge](https://esolangs.org/wiki/Befunge) by [Chris Pressey](https://catseye.tc/article/General_Information#chris-pressey) is an esoteric programming language. Here is Alexios Chouchoulas's pseudo-quine using the historical Befunge-97 dialect:

``` Befunge
      060p070                                                           p'O80v
    pb2*90p4$4>                                                         $4$>v>
  v4$>4$>4$>4$>#                                                        ARGH>!
 <{[BEFUNGE_97]}>                                                       FUNGE!
 ##:-:##   #####*         4$*>4$      >060p>    60g80g -!#v_  60g1+     60p60v
 #vOOGAH               **>4$>^!!eg    nufeB^    $4$4$4 $4<v#<<v-*2a::   v7-1g<
 #>70g>90g-!          #@_^Befunge!!   123456    123456 VvVv!#!>Weird!   >0ggv*
  ^$4$4p07+1g07      ,a<$4<   <$4$4<  <$4$4<    <$4$4< <<#<*-=-=-=-=-*  -=-=v*
   ::48*-#v_>,4$>    4$4$4     $4$4$  4$4$4$    4$4$4$ 4$^*!*   XXXXXX   XXX> 
     BOINK>$60g1-7  0g+d2*     %'A+,1 $1$1$1    $1$1$1 $>^<$     HAR!!!  8888 
        Befunge_is  such_a     pretty langua    ge,_is n't_i     t?_It_  8888 
           looks_so much_l     ike_li ne_noi    se_and it's_     STILL_  ‘88’ 
Turing-     Complet e!_Cam     ouflag e_your    code!! Confu     se_the       
hell_out   of_every one_re     ading_ your_co  de._Oh, AND_y     ou.:-) ,o88o.
 Once_this_thing_i   s_code   d,_rea  ding_it_back_ver ges_on   the_imp 888888
  ossible._Obfusc     ate_the_obfus    cated!_Befunge_ debuggers_are__  888888
   your_friends!       By:_Alexios     Chouchou las... X-X-X-X-X-X-X!   888888
      -=*##*=-           \*****/         9797*  -=97=- !@-*=  *****     ‘"88P’
                                                       *!@-*                  
                                                       =*!@-                  
                                                       -=*!@                  
                                                       @-=*!                  
```

And it prints out:

``` txt
      GHIJKLM                                                           UVWXYZ 
    FGHIJKLMNOP                                                         VWXYZA 
  EFGHIJKLMNOPQR                                                        WXYZAB 
 EFGHIJKLMNOPQRST                                                       XYZABC 
 FGHIJKL   PQRSTU         EFGHIJ      QRSTUV    ABCDEF HIJKL  OPQRS     YZABCD 
 GHIJKLM               CDEFGHIJKLM    RSTUVW    BCDEFG IJKLMNOPQRSTUV   ZABCDE 
 HIJKLMNOPQR          CDEFGHIJKLMNO   STUVWX    CDEFGH JKLMNOPQRSTUVW   ABCDEF 
  JKLMNOPQRSTUV      CDEFGH   LMNOPQ  TUVWXY    DEFGHI KLMNOPQRSTUVWXY  BCDEFG 
   LMNOPQRSTUVWXY    DEFGH     NOPQR  UVWXYZ    EFGHIJ LMNOPQ   UVWXYZ   DEFG  
     OPQRSTUVWXYZA  DEFGHI     OPQRST VWXYZA    FGHIJK MNOPQ     WXYZAB  EFGH  
        STUVWXYZAB  EFGHIJ     PQRSTU WXYZAB    GHIJKL NOPQR     XYZABC  FGHI  
           WXYZABCD FGHIJK     QRSTUV XYZABC    HIJKLM OPQRS     YZABCD  GHIJ  
MNOPQRS     YZABCDE GHIJKL     RSTUVW YZABCD    IJKLMN PQRST     ZABCDE        
NOPQRSTU   YZABCDEF HIJKLM     STUVWX ZABCDEF  IJKLMNO QRSTU     ABCDEF HIJKLM 
 PQRSTUVWXYZABCDEF   JKLMNO   STUVWX  ABCDEFGHIJKLMNOP RSTUVW   ABCDEFG IJKLMN 
  RSTUVWXYZABCDEF     LMNOPQRSTUVWX    CDEFGHIJKLMNOPQ STUVWXYZABCDEFG  JKLMNO 
   TUVWXYZABCDEF       NOPQRSTUVWX     DEFGHIJK MNOPQR TUVWXYZABCDEFG   KLMNOP 
      XYZABCDE           QRSTUVW         GHIJK  NOPQRS UVWXY  BCDEF     LMNOPQ 
                                                       VWXYZ                   
                                                       WXYZA                   
                                                       XYZAB                   
                                                       YZABC
```

### Image2ascii

Make your own ASCII animations. [image2ascii](https://github.com/michaelkofron/image2ascii) and its [web-animation example](https://github.com/michaelkofron/image2ascii/blob/main/MakingWebAnimations/run.rb) inspired this recipe.

The converter below uses RMagick directly instead of writing temporary JPEGs through image2ascii. This avoids its terminal-dependent initialization and keeps text separate from HTML.

Requirements: Ruby 3.2 or newer for current RMagick 7, ImageMagick, and FFmpeg for the optional video conversion. On Debian/Ubuntu:

``` sh
sudo apt update
sudo apt-get install ruby-full build-essential pkg-config imagemagick libmagickwand-dev ffmpeg
sudo gem install rmagick
```

The input is a GIF. To turn an MP4 into a looping 12-fps GIF with [FFmpeg](https://ffmpeg.org/):

``` sh
ffmpeg -i input.mp4 -vf "fps=12,scale=480:-1:flags=lanczos,split[s0][s1];[s0]palettegen[p];[s1][p]paletteuse" -loop 0 animation.gif
```

Save this as `run.rb`. It coalesces partial GIF frames before resizing them, preserves frame delays, and writes a JSON array of `{text, delay_ms}` objects. Delays below 20 ms use a 20-ms minimum.

``` rb title="run.rb"
require 'rmagick'
require 'json'

WIDTH = 100
CHARS = ' .:-=+*#%@'

def ascii_text(frame)
  height = [(frame.rows * WIDTH.fdiv(frame.columns) / 2).round, 1].max
  scaled = frame.resize(WIDTH, height)
  rows = Array.new(height) { Array.new(WIDTH) }
  scaled.each_pixel do |pixel, x, y|
    brightness = (0.2126 * pixel.red + 0.7152 * pixel.green + 0.0722 * pixel.blue)
    brightness *= pixel.alpha.fdiv(Magick::QuantumRange)
    index = (brightness / Magick::QuantumRange * (CHARS.length - 1)).round
    rows[y][x] = CHARS[index.clamp(0, CHARS.length - 1)]
  end
  scaled.destroy!
  rows.map(&:join).join("\n")
end

abort 'Usage: ruby run.rb animation[.gif]' unless ARGV.length == 1
input = ARGV[0]
input += '.gif' unless File.extname(input).downcase == '.gif'
abort "GIF file not found: #{input}" unless File.file?(input)

images = Magick::ImageList.new(input).coalesce
abort 'Input must contain GIF frames' if images.empty? || images.first.format != 'GIF'
frames = images.map do |frame|
  abort 'Invalid GIF tick rate' unless frame.ticks_per_second.positive?
  delay = (1000.0 * frame.delay / frame.ticks_per_second).round
  { text: ascii_text(frame), delay_ms: [delay, 20].max }
end
output = File.join(File.dirname(input), "#{File.basename(input, File.extname(input))}.json")
File.write(output, JSON.generate(frames), encoding: 'UTF-8')
puts "Wrote #{frames.length} frames to #{output}"
```

Run `ruby run.rb animation` or `ruby run.rb animation.gif`. Both read `animation.gif` and replace `animation.json` beside it.

Now we can create a web page with the animated ASCII video. The script created a file named `animation.json` containing all ASCII frames.

Use a monospaced font and a `<pre>` element to preserve spaces and newlines. Save the following page beside the JSON; no separate font file is needed:

``` html title="index.html"
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>ASCII animation</title>
    <style>
        body {margin: 0; min-height: 100vh; display: grid; place-content: center; background: black; color: rgb(50, 255, 50);}
        #ascii {font: 6px/1 monospace; white-space: pre;}
    </style>
</head>
<body>
    <pre id="ascii" aria-label="ASCII animation"></pre>
    <p id="error" role="alert" hidden></p>
    <script>
        const display = document.getElementById("ascii");
        fetch("animation.json")
            .then(response => {
                if (!response.ok) throw new Error(`HTTP ${response.status}`);
                return response.json();
            })
            .then(frames => {
                if (!Array.isArray(frames) || frames.length === 0 ||
                    !frames.every(frame => frame && typeof frame.text === "string" &&
                        Number.isInteger(frame.delay_ms) && frame.delay_ms >= 20 &&
                        frame.delay_ms <= 2147483647)) {
                    throw new Error("Invalid animation frames");
                }
                let index = 0;
                function advance() {
                    const frame = frames[index];
                    display.textContent = frame.text;
                    index = (index + 1) % frames.length;
                    setTimeout(advance, frame.delay_ms);
                }
                advance();
            })
            .catch(error => {
                console.error(error);
                const message = document.getElementById("error");
                message.textContent = `Could not load animation: ${error.message}`;
                message.hidden = false;
            });
    </script>
</body>
</html>
```

Be sure to change `fetch("animation.json")` to the correct output file in case you named it differently.

To test locally, run `python3 -m http.server 8008 --bind 127.0.0.1` from that directory and open <http://127.0.0.1:8008/>. Fetching JSON requires HTTP rather than opening the HTML as a `file:` URL.

### Toilet

- Install ```sudo apt install toilet```
- Use Toilet ```toilet 0xfab1.net```

``` txt
  mmmm           m""         #      mmm                           m
 m"  "m m   m  mm#mm   mmm   #mmm     #           m mm    mmm   mm#mm
 #  m #  #m#     #    "   #  #" "#    #           #"  #  #"  #    #
 #    #  m#m     #    m"""#  #   #    #           #   #  #""""    #
  #mm#  m" "m    #    "mm"#  ##m#"  mm#mm    #    #   #  "#mm"    "mm
```

Another example: ```toilet -kf mono12 0xfab1.net```

``` txt
  ▄▄▄▄             ▄▄▄▄       ▄▄        ▄▄▄
 ██▀▀██           ██▀▀▀       ██       █▀██                      ██
██    ██▀██  ██▀███████▄█████▄██▄███▄    ██     ██▄████▄ ▄████▄███████
██ ██ ██  ████    ██   ▀ ▄▄▄████▀  ▀██   ██     ██▀   ████▄▄▄▄██ ██
██    ██  ▄██▄    ██  ▄██▀▀▀████    ██   ██     ██    ████▀▀▀▀▀▀ ██
 ██▄▄██  ▄█▀▀█▄   ██  ██▄▄▄██████▄▄██▀▄▄▄██▄▄▄████    ██▀██▄▄▄▄█ ██▄▄▄
  ▀▀▀▀  ▀▀▀  ▀▀▀  ▀▀   ▀▀▀▀ ▀▀▀▀ ▀▀▀  ▀▀▀▀▀▀▀▀▀▀▀▀    ▀▀  ▀▀▀▀▀   ▀▀▀▀
```

Another example with color: ```toilet -f mono12 -F metal 0xfab1```

![toilet-color](_toilet-color.webp)

You can also use toilet to pipe stuff e.g. this example for the current time:

``` sh
while true; do clear; echo "$(date '+%D %T' | toilet -f term -F border --gay)"; sleep 1; done
```

![toilet-time](_toilet-time.webp)

### Figlet

- Install ```sudo apt install figlet```
- Use Figlet ```figlet 0xfab1.net```

``` txt
  ___        __       _     _              _
 / _ \__  __/ _| __ _| |__ / |  _ __   ___| |_
| | | \ \/ / |_ / _` | '_ \| | | '_ \ / _ \ __|
| |_| |>  <|  _| (_| | |_) | |_| | | |  __/ |_
 \___//_/\_\_|  \__,_|_.__/|_(_)_| |_|\___|\__|
```

Another example: ```figlet -c -k -w 100 -f shadow 0xfab1.net```

Example output:

``` txt
  _ \           _|         |    _ |                  |
 |   | \ \  /  |     _` |  __ \   |     __ \    _ \  __|
 |   |  `  <   __|  (   |  |   |  |     |   |   __/  |
\___/   _/\_\ _|   \__,_| _.__/  _| _) _|  _| \___| \__|
```

FIGlet uses `.flf` fonts. Preview the installed fonts without splitting filenames:

``` sh
for font in /usr/share/figlet/*.flf; do
    [ -f "$font" ] || continue
    printf '\n%s\n' "${font##*/}"
    figlet -f "$font" 0xfab1.net
done
```

### Font gallery

These previews include Unicode/TOIlet styles. TOIlet supports `.tlf` fonts as well as FIGlet-compatible `.flf` fonts; `.tlf` files are not interchangeable with FIGlet's font format.

``` txt

░████░               ▒████             ██         ░███
██████               █████             ██         ████
▒██  ██▒              ██                ██         █▒██
██▒  ▒██  ███  ███  ███████    ▒████▓   ██░███▒      ██
██    ██   ██▒▒██   ███████    ██████▓  ███████▒     ██
██ ██ ██   ▒████▒     ██       █▒  ▒██  ███  ███     ██
██ ██ ██    ████      ██        ▒█████  ██░  ░██     ██
██    ██    ▒██▒      ██      ░███████  ██    ██     ██
██▒  ▒██    ████      ██      ██▓░  ██  ██░  ░██     ██
▒██  ██▒   ▒████▒     ██      ██▒  ███  ███  ███     ██        ██
██████    ██▒▒██     ██      ████████  ███████▒  ████████     ██
░████░   ███  ███    ██       ▓███░██  ██░███▒   ████████     ██


                    ██
                    ██
██░████    ░████▒   ███████
███████▓  ░██████▒  ███████
███  ▒██  ██▒  ▒██    ██
██    ██  ████████    ██
██    ██  ████████    ██
██    ██  ██          ██
██    ██  ███░  ▒█    ██░
██    ██  ░███████    █████
██    ██   ░█████▒    ░████


                ▒██         █
▓██▓           █░          █      ███                           █
▒█  █▒          █           █        █                           █
█░  ▒█ █▒ ▒█  █████  ░███░  █▓██     █           █▒██▒   ███   █████
█    █ ░█ █░    █    █▒ ▒█  █▓ ▓█    █           █▓ ▒█  ▓▓ ▒█    █
█  █ █  ▓█▓     █        █  █   █    █           █   █  █   █    █
█    █  ░█░     █    ▒████  █   █    █           █   █  █████    █
█░  ▒█  ███     █    █▒  █  █   █    █           █   █  █        █
▒█  █▒ ░█ █░    █    █░ ▓█  █▓ ▓█    █      █    █   █  ▓▓  █    █░
▓██▓  █▒ ▒█    █    ▒██▒█  █▓██   █████    █    █   █   ███▒    ▒██


⓪ⓧⓕⓐⓑ①⊙ⓝⓔⓣ
┏━┃┃ ┃┏━┛┏━┃┏━ ━┃  ┏━ ┏━┛━┏┛
┃┛┃ ┛ ┏━┛┏━┃┏━┃ ┃  ┃ ┃┏━┛ ┃
━━┛┛ ┛┛  ┛ ┛━━ ━━┛┛┛ ┛━━┛ ┛
╔═║║ ║╔═╝╔═║╔═ ═║  ╔═ ╔═╝═╔╝
║╝║ ╝ ╔═╝╔═║╔═║ ║  ║ ║╔═╝ ║
══╝╝ ╝╝  ╝ ╝══ ══╝╝╝ ╝══╝ ╝
┏━┓╻ ╻┏━╸┏━┓┏┓ ╺┓  ┏┓╻┏━╸╺┳╸
┃┃┃┏╋┛┣╸ ┣━┫┣┻┓ ┃  ┃┗┫┣╸  ┃
┗━┛╹ ╹╹  ╹ ╹┗━┛╺┻╸╹╹ ╹┗━╸ ╹
000  X   X FFFFF   A   BBBB   1      N   N EEEEE TTTTT
0   0  X X  F      A A  B   B 11      NN  N E       T
0 0 0   X   FFFF  AAAAA BBBB   1      N N N EEEE    T
0   0  X X  F     A   A B   B  1  ..  N  NN E       T
000  X   X F     A   A BBBB  111 ..  N   N EEEEE   T


▄▄▄▄                 ▄▄▄▄             ▄▄          ▄▄▄
██▀▀██               ██▀▀▀             ██         █▀██
██    ██  ▀██  ██▀  ███████    ▄█████▄  ██▄███▄      ██
██ ██ ██    ████      ██       ▀ ▄▄▄██  ██▀  ▀██     ██
██    ██    ▄██▄      ██      ▄██▀▀▀██  ██    ██     ██
██▄▄██    ▄█▀▀█▄     ██      ██▄▄▄███  ███▄▄██▀  ▄▄▄██▄▄▄     ██
▀▀▀▀    ▀▀▀  ▀▀▀    ▀▀       ▀▀▀▀ ▀▀  ▀▀ ▀▀▀    ▀▀▀▀▀▀▀▀     ▀▀


                    ██
██▄████▄   ▄████▄   ███████
██▀   ██  ██▄▄▄▄██    ██
██    ██  ██▀▀▀▀▀▀    ██
██    ██  ▀██▄▄▄▄█    ██▄▄▄
▀▀    ▀▀    ▀▀▀▀▀      ▀▀▀▀

▄▄▄▄           ▄▀▀         █      ▄▄▄                           ▄
▄▀  ▀▄ ▄   ▄  ▄▄█▄▄   ▄▄▄   █▄▄▄     █           ▄ ▄▄    ▄▄▄   ▄▄█▄▄
█  ▄ █  █▄█     █    ▀   █  █▀ ▀█    █           █▀  █  █▀  █    █
█    █  ▄█▄     █    ▄▀▀▀█  █   █    █           █   █  █▀▀▀▀    █
█▄▄█  ▄▀ ▀▄    █    ▀▄▄▀█  ██▄█▀  ▄▄█▄▄    █    █   █  ▀█▄▄▀    ▀▄▄


░▄▀▄░█░█░█▀▀░█▀█░█▀▄░▀█░░░░░█▀█░█▀▀░▀█▀
░█/█░▄▀▄░█▀▀░█▀█░█▀▄░░█░░░░░█░█░█▀▀░░█░
░░▀░░▀░▀░▀░░░▀░▀░▀▀░░▀▀▀░▀░░▀░▀░▀▀▀░░▀░

.m,        mm      .,    .m
W"W       ]P"      ][    PW                  ][
][ ]['W W`]WWW  dWW,]bWb   W       ]bWW, dWb ]WWW
][W][ ]W[  ][   `md[]P T[  W       ]P ][]bmd[ ][
][ ][ .W,  ][  .W"T[][ ][  W       ][ ][]P""` ][
WmW  d"b  ][  ]bmW[]WmW`.mWm,  W  ][ ]['Wmm[ ]bm
'"` '" "` '`   ""'`'`"` '"""`  "  '` '` '""   ""


mm      ."     ]   .m               .
.`',. . .dm  m, ]m,  ]      ..,  m, .dm
] ,[ b[  ]  ' ] ]`T  ]      ]`] ]`]  ]
]  [ d,  ]  ."T ] ]  ]      ] ] ]""  ]
bd .`\  ]  'mT ]bP .dm  ]  ] ] 'b/  'm


▞▀▖   ▗▀▖   ▌ ▗▌         ▐
▌▞▌▚▗▘▐  ▝▀▖▛▀▖▌   ▛▀▖▞▀▖▜▀
▛ ▌▗▚ ▜▀ ▞▀▌▌ ▌▌ ▗▖▌ ▌▛▀ ▐ ▖
▝▀ ▘ ▘▐  ▝▀▘▀▀▝▀ ▝▘▘ ▘▝▀▘ ▀
⣎⣵ ⡀⢀ ⣰⡁ ⢀⣀ ⣇⡀ ⢺    ⣀⡀ ⢀⡀ ⣰⡀
⠫⠜ ⠜⠣ ⢸  ⠣⠼ ⠧⠜ ⠼⠄ ⠶ ⠇⠸ ⠣⠭ ⠘⠤

▗▄▖        ▄▄      ▗▖    ▗▄
█▀█       ▐▛▀      ▐▌    ▛█                  ▐▌
▐▌ ▐▌▝█ █▘▐███  ▟██▖▐▙█▙   █       ▐▙██▖ ▟█▙ ▐███
▐▌█▐▌ ▐█▌  ▐▌   ▘▄▟▌▐▛ ▜▌  █       ▐▛ ▐▌▐▙▄▟▌ ▐▌
▐▌ ▐▌ ▗█▖  ▐▌  ▗█▀▜▌▐▌ ▐▌  █       ▐▌ ▐▌▐▛▀▀▘ ▐▌
█▄█  ▟▀▙  ▐▌  ▐▙▄█▌▐█▄█▘▗▄█▄▖  █  ▐▌ ▐▌▝█▄▄▌ ▐▙▄
▝▀▘ ▝▀ ▀▘ ▝▘   ▀▀▝▘▝▘▀▘ ▝▀▀▀▘  ▀  ▝▘ ▝▘ ▝▀▀   ▀▀

▄▄      ▗▀     ▐   ▗▄               ▗
▗▘▝▖▗ ▗ ▗▟▄  ▄▖ ▐▄▖  ▐      ▗▗▖  ▄▖ ▗▟▄
▐ ▖▌ ▙▌  ▐  ▝ ▐ ▐▘▜  ▐      ▐▘▐ ▐▘▐  ▐
▐  ▌ ▟▖  ▐  ▗▀▜ ▐ ▐  ▐      ▐ ▐ ▐▀▀  ▐
▙▟ ▗▘▚  ▐  ▝▄▜ ▐▙▛ ▗▟▄  ▐  ▐ ▐ ▝▙▞  ▝▄

０ｘｆａｂ１．ｎｅｔ
```

### asciimatics

[Asciimatics](https://github.com/peterbrittain/asciimatics) is a package to help people create full-screen text UIs on any platform. It comes with some very cool samples!

- Install: ```pip install asciimatics``` (Note: depending on the sample/demo there are more dependencies)
- Documentation: <https://asciimatics.readthedocs.io>
- Samples: <https://github.com/peterbrittain/asciimatics/tree/master/samples>

### ART

ART is a Python library for decorative text and small text-art figures.

- Source: <https://github.com/sepandhaghighi/art>
- Docs: <https://www.4r7.ir/>
- Install: ```pip install art```

Example `art-example.py`

``` py
from art import text2art

print(text2art("0xfab1", font="block", chr_ignore=True))
```

```txt
.----------------.  .----------------.  .----------------.  .----------------.  .----------------.  .----------------.
| .--------------. || .--------------. || .--------------. || .--------------. || .--------------. || .--------------. |
| |     ____     | || |  ____  ____  | || |  _________   | || |      __      | || |   ______     | || |     __       | |
| |   .'    '.   | || | |_  _||_  _| | || | |_   ___  |  | || |     /  \     | || |  |_   _ \    | || |    /  |      | |
| |  |  .--.  |  | || |   \ \  / /   | || |   | |_  \_|  | || |    / /\ \    | || |    | |_) |   | || |    `| |      | |
| |  | |    | |  | || |    > `' <    | || |   |  _|      | || |   / ____ \   | || |    |  __'.   | || |     | |      | |
| |  |  `--'  |  | || |  _/ /'`\ \_  | || |  _| |_       | || | _/ /    \ \_ | || |   _| |__) |  | || |    _| |_     | |
| |   '.____.'   | || | |____||____| | || | |_____|      | || ||____|  |____|| || |  |_______/   | || |   |_____|    | |
| |              | || |              | || |              | || |              | || |              | || |              | |
| '--------------' || '--------------' || '--------------' || '--------------' || '--------------' || '--------------' |
'----------------'  '----------------'  '----------------'  '----------------'  '----------------'  '----------------'
```

Example `art-random-example.py`

``` py
from art import randart

for _ in range(100):
    print(randart() + "\n")
```

Don't forget to use lolcat to run this :)

``` sh
python3 art-random-example.py | lolcat
```

Sample output of `art-random-example.py` (random choices vary):
```
'-=,o

>:)

/V\

|-o-| (-o-) |-o-|

@}~}~~~

:o + :p = 69

< )))) ><

(o'3'o)

^.--.^

(  . Y .  )

><>

[($)]

(_!_)

.,.,\______/,..,.,

B-)

--------{---(@

< )))) ><

[{-_-}] ZZZzz zz z...

@(o),(o)

(-(-_-(-_(-_(-_-)_-)-_-)_-)_-)-)

c[_]

^.--.^

(O.O)

@__

@__

(///_ ;)

(:)

:-/

:-I

^i^

[^_^]

(///_ ;)

\*/

Y_Y

><>

l_D

:-P~~~

=:-)

[|^^^^^^^

o==[]::::::::::::::::>

<-|-'_'-|->

~(^-^)~

,/\,/\,/\,/\,/\,/\,o

@( * O * )@

:-"

8====D

(. )( .)

V(-.o)V

::)

~~~~~~\o/~~~~~/\~~~~~

=:-)

=:-(

<^__)~

8======D

(-.-)Zzz...

>>-;;;------;;-->

\m/_(>_<)_\m/

t(-_-t)

d(-_-)b

===========(8888)

>:-D

\,,/(^_^)\,,/

-_-

O.o

-_-

O=('-'Q)

(<>..<>)

::)

(U) [^_^] (U)

[|^^^^^^^

(O.O)

q:o)

(===||:::::::::::::::>

[^_^]

><>

@}~}~~~

O.o

(__!__)

<-|-'_'-|->

<3

:o + :p = 69

\m/_(>_<)_\m/

<(''<)  <( ' ' )>  (> '')>

l_D

<^__)~

O==I======>

@-}--

V(-.o)V

(| - _ - |)

^O^

-_-

/W\

(===||:::::::::::::::>

8=D

Y_Y

^_^

@(o),(o)

(-.-)Zzz...

---=======[}

.,.,\______/,..,.,
```
