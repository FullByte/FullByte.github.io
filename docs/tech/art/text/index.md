---
date: 2023-12-22
modified: 2023-12-22
description: A collection of text art, character sets, terminal experiments, and recordings.
tags:
- Tech
- Art
---

# Text Art

``` txt
                        /#,                                                     
                 ,@%&&@       @                                                 
               (   , (&***,,,,...,@*                                            
              %  &,****,.,,,.,,,.,,,..%                                         
              @&***%*,,..................                                       
              ,/*****,,,.,,,.,,,.,,,.,,,.,                                      
             @,******,.,.,.,.,.,.,.,.,.,..                                      
             @,******,,,.,,,.,,,.,,,.,,,,,.@                                    
             *,*******,.....,*,,,,,,,,,,,.,,*                                   
              @,******,,&**,.,,,..,%/,,,.,,,.,.                                 
               #*******&**,,,#@@&(/(@@#.       /                                
               .,**@#**@,,, @@       #.        @                                
                @,*@*@*&.,,         &&&(,....@@                                 
               @ @@@**%**@.,      @,,,,,.,,,,,*                                 
               %  @@&*****.,.,,,.,,,*******%@(                                  
                (,&@/*****,,*&%/****,***,***,*.*                                
                 **/******@//*,,,,,,,,,,,,,,,,,.,                @*%(#&&#       
                   /(**%*//*,***,***,***,***,**,@              @#/#&#%#((/@     
                    #***//,*,*,*,/,*,*,*,*,*,*,*,&            ,*/@#%//#((#@@    
                    &**@*/*,,**,@@@#/***,****(@@             *(&(%(@ (/&/,,,,., 
                    %****@//**,,,,,,,,**/#.                  //%%##%(##%##%@#,..
                    (*****&,/***,***,*/@                     #%//@#(#(#&....*%  
                   .,*********(@@@@%**,@                     @**@////%,.,,,,,.  
                 ,,,,,,,,/#&@@&#/*,,,,,,   /@                 @,*******%,,,,,.@ 
                ( ,,,,,,,,,       ( (,,,@ /,,*                .,*,.,@*@*,,,*,.* 
                @.,,,,,,,,       @    **,   @,,#%@@#           @**,(*,,,,,,,.,% 
              *@@@/,,,/@@%,     #            %,          #&   ***,.,,,.,.,,,@   
         .#.,,,,,,,   @,,,,,,,                 *,     @*****@***,,,,.,,,.,,@    
       & ,,,,,,,,,      %,,,,                   (,,,.**,....,**.............    
      .,,,,,,,,,.        (,,,                    (, **,,.,,,.,,,.,,,.,,,.,@     
      ,,,,,,,,,,         @,,.                     /@***,.,.,.,.,.,.,.,.,,(      
    (,,,,,,,,,,          %,,                       #****,,,,.,,,.,,,.,,,(       
     @************/@(    @,,                       %*******,...........@        
     %********,,.,,,.,@,,,,,.,                        &&%,,*******,,@,          
     ,*******,,,.,.,,,,,,,,,                             /                     
```

I love [ASCII art](https://en.wikipedia.org/wiki/ASCII_art), and these pages collect some beautiful things I found. Most of the work is someone else's. Some of it was hard to find, so I want to make sure it is not lost. Links were added where known.

## Formats and fonts

- [ASCII](ascii.md): character pictures, generators, and animations.
- [ANSI](ansi.md): terminal colors, cursor control, and BBS artwork.
- [PETSCII](PETSCII.md): Commodore graphics and a C64 BASIC example.
- [Unscii](unscii.md): fonts for character-cell art.
- [Emoji](emoji.md): URL encoding and double-height terminal experiments.

## Terminal delivery

- [Console](console.md)
- [BBS](bbs.md)
- [curl](curl.md)
- [SSH](ssh.md)
- [Telnet](telnet.md)
- [tracert](tracert.md)

## Recordings

[asciinema](https://asciinema.org/) records terminal output and its timing, rather than capturing video. This makes it useful for sharing animated text art and other terminal sessions.

[svg-term-cli](https://github.com/marionebl/svg-term-cli) can turn supported asciicast recordings into animated SVG. Install the CLI with npm, then render this hosted MapSCII recording:

```sh
npm install -g svg-term-cli
svg-term --cast=117813 --out MapSCII.svg --window
```

## Further resources

- <https://ascii.co.uk/animated>
