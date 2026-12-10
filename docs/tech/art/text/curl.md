---
date: 2023-12-22
modified: 2025-03-25
description: Generate terminal QR codes and watch text animations streamed through curl.
tags:
- Tech
- Art
---

# curl

These services return terminal text directly; the animation commands stream frames and cursor-control sequences rather than downloading scripts to execute. Press **Ctrl+C** to stop a stream. The snapshots below show individual frames.

In Windows PowerShell 5.1, use `curl.exe` to invoke curl rather than its `Invoke-WebRequest` alias.

## QR code

- Link: <https://qrenco.de/>
- Use: ```curl https://qrenco.de/0xfab1.net```

This example encodes `0xfab1.net`, not `https://0xfab1.net`. The service appends an LF newline to the encoded text, even when the input has no trailing newline. For complete URLs, spaces, or embedded newlines, send the payload through stdin as a form field instead:

```sh
printf '%s' 'https://0xfab1.net?one=1&two=two words' |
  curl --fail --form '-=<-' https://qrenco.de/
```

This avoids treating `?` and `&` in the payload as request-URL delimiters.

Example:

```txt
█████████████████████████████
█████████████████████████████
████ ▄▄▄▄▄ █▀▀ ▄ █ ▄▄▄▄▄ ████
████ █   █ █▀▀▄▄ █ █   █ ████
████ █▄▄▄█ █▀▄█▀▄█ █▄▄▄█ ████
████▄▄▄▄▄▄▄█▄▀▄█▄█▄▄▄▄▄▄▄████
████ ▄ ▄▄▀▄▄▄▀▀ ▀ ▀ ▀▄█ ▀████
████ ▄██ ▄▄▀▄  ▀ ▀▄▀▀▀ ▄█████
██████▄█▄▄▄▄ █ █ ▀▄▀ ▀▀▀▀████
████ ▄▄▄▄▄ █▄▄▀▄█ █▄█▀▀▀▀████
████ █   █ █ ▀▀▄▀ ▄▄▀█▀█▄████
████ █▄▄▄█ █ ▀ █▄██ ▀  ██████
████▄▄▄▄▄▄▄█▄▄▄████▄███▄█████
█████████████████████████████
█████████████████████████████
```

## Parrot

- Link: <https://github.com/hugomd/parrot.live>
- Use: ```curl https://parrot.live```
- Download [parrot.cast](_parrot.cast)
- View: <https://asciinema.org/a/239367>

Example:

```txt
                            .ccccc.
                        .cc;'coooxkl;.
                    .:c:::c:,,,,,;c;;,.'.
                .clc,',:,..:xxocc;'..c;
                .c:,';:ox:..:c,,,,,,...cd,
                .c:'.,oxxxxl::l:.,loll;..;ol.
                ;Oc..:xxxxxxxxx:.,llll,....oc
            .,;,',:loxxxxxxxxx:.,llll;.,,.'ld,
            .lo;..:xxxxxxxxxxxx:.'cllc,.:l:'cO;
        .:;...'cxxxxxxxxxxxxoc;,::,..cdl;;l'
        .cl;':,'';oxxxxxxdxxxxxx:....,cooc,cO;
    .,,,::;,lxoc:,,:lxxxxxxxxxxxo:,,;lxxl;'oNc
.cdxo;':lxxxxxxc'';cccccoxxxxxxxxxxxxo,.;lc.
.loc'.'lxxxxxxxxocc;''''';ccoxxxxxxxxx:..oc
olc,..',:cccccccccccc:;;;;;;;;:ccccccccc,.'c,
Ol;......................................;l'
```

## asciiquarium

- Link: <https://github.com/kilimnik/asciiquarium.live>
- Use: ```curl http://asciiquarium.live```

## ascii.live

Source: <https://github.com/hugomd/ascii-live>

### Run Forrest Run

- Use: ```curl https://ascii.live/forrest```

Example:

```txt
                    .':xc.
                    .:ccxOd'
                    ,l';dOxo'
                    ';:ccll.
                .,,:clol,'.
                'lddddxdoc.
            'codxkdc:cdo;.
            'loxd:,,;:cclc.
            'ccxx;.',:ccc;.
            .;:ld:'';llccol;;,;:,.
            .;col:cdkdc:ccc:;:cl.
                'ccdxxOOdoc....,,.
                .;:ododkOOx:
                .:,,,,,:oxOOo,
    ..        'c;:cc:,,;cdkko'
    'ldxl,......;:;cooooc;;;cdkd:.
;olodolcccloxdc;cllo:..',;:oxd'
.clloc,,:c:;;:loc:clld;   ,l;lxd,
.;,''.  .....'.',;:cl:.   'c;cdd,
                .....     'l;:lo'
                        .;:;:l'
                            .:;:l:.
                            .::oxl'.
                            'c:oxxool.
                            .,,,;;;;,
```

### Rickroll

- Use: ```curl https://ascii.live/rick```

Example:

```txt
ttttttffffttfLLftff1:,ii,,,,iiiiii1ffffftt11tttt1ttt111fffttfffttttfft
tttttttttttttfffffff1,,,,,,,iiiii1tffffffftt1ttt1111111tfftffffttttttt
fffffffftttt1tffftft1i,,,,,,,iiii1ttfffffttt1tffft11111tfttfffttt1tttt
ffffffft1tftt1tft1,ii,,,,,,,,ii1111ttftft11tttttfft1111tt1tffttffttfff
ffffffft1tttt1ii,,.:i,,,i,iii111t111ttt111tffttttftt1111tt1ttttfft1tff
fftfttt111ii,:,....,i1,,iiiii1i:,,,i11111tfffft11t11111tfftttttttt1tff
tt1111ii,:,.........,11iiii,,11,::,,,:,1tftfffft1111111tttt11ttfft11tt
11111:,.............:1tt1iii1t1,,:,:,,.,:1tffftt11t1111ttt11tt1tffftt1
tttt,................:iiiiii11,:,:,:,,,,.:tttt111tt1111ttt11tf1tffffft
ttt1,.................,,,,,:,:.,:i:,,,,,,,it11111111111tt111tft1tfffft
ttti...................:,,,,,:,,:1,.......,t1tt11111111111t11tf1tffftt
tt1:...................,,:,,,:..,1,.......:tt111t11t1111111111t1tffttt
11,.....................:,:,,,..,,:.......,111tttt11111111tttt11tttfLf
11,.....................,::,,,..,:,.......,1ttttttt111111tttffttttffLL
1,.......................:::,,..,:,........itttttttt1111tttttfftttffff
1,.......................,,,,,:,,:,........,11tttt11111111ttffttttffLL
i,.....................,::,i,,,,,:.........:111tt1111111111tttttttffLL
i.....................,:::,i,i:.,:,........,1t1111t111111t111ttfttffLL
,.....................,:::,,,,,.,:..........1tt111tt11111ttt1tffttffff
:......................:::::,...,:..........:i1tttt1tt111t1111tttttftt
i.......................... ....,,.......... .,,:i11iii11111tt1t1ttfff
1,...     ......................,:............   .,:::,iiii1111111tftt
1t1i,,::::......................,:..,:..   .......,::,,,,,,iii11111ttt
11ttttttt1,.....................,:......:,..    ..,:,,,:,,,iiii1111111
111111111i,.................,::..,.... ,tt1ii,,,.. ..,:i,,iii111111111
111111111i,.................,,:,,,......1tttttt11i,,::itt11t1111111111
111111111i,................ ,,:::,......it1t1tttttttttt11tt11t11111111
111111111,................. ,,,::,......it1tttttttt1111111t11111111111
```
