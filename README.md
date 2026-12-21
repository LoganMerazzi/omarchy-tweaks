# omarchy-tweaks

**English** · [Português](README.pt-BR.md)

Small shortcuts and scripts for [Omarchy](https://omarchy.org/) that didn't
deserve a repository each.

## Install

```
git clone https://github.com/LoganMerazzi/omarchy-tweaks ~/Projects/omarchy-tweaks
~/Projects/omarchy-tweaks/install.sh
```

`install.sh` symlinks the scripts in `bin/` into `~/.local/bin` and appends one
line to `~/.config/hypr/bindings.lua` that loads `hypr/bindings.lua` from this
repo (backing the file up first). Running it again changes nothing. To undo:
`./install.sh --uninstall`.

## What's inside

### Super + Ctrl + G: jump to the game

Switched workspaces with a game open and lost track of it? `Super + Ctrl + G`
jumps straight to the game, on whatever workspace it is, and raises it above
Steam. With no game open it goes to the Steam window; with Steam closed, it
starts Steam.

It works with any window Omarchy tags as `game` (Proton games, native Steam
games, RetroArch, Minecraft…).

### `instrument-audio`: instrument input only while the game runs

Guitar games like Rocksmith+ listen to the default microphone. This wrapper
switches the default microphone to your audio interface's instrument input
while the game runs, and switches back to the previous one when you quit.

Find the input's name with `pactl list short sources` and put it in the game's
launch options in Steam (Properties → General):

```
INSTRUMENT_SOURCE='Scarlett_Solo.*Mic2' instrument-audio %command%
```

`INSTRUMENT_SOURCE` is a regex. If no input matches, the game starts normally
with the current microphone and a notification says so.

## See also

- [omarchy-vitrola](https://github.com/LoganMerazzi/omarchy-vitrola): Spotify record player (`Super + Shift + M`)
- [omarchy-tarefas](https://github.com/LoganMerazzi/omarchy-tarefas): to-do list in the bar (`Ctrl + Alt + T`)

## License

MIT
