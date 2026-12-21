# omarchy-tweaks

[English](README.md) · **Português**

Atalhos e scripts pequenos pro [Omarchy](https://omarchy.org/) que não
mereciam um repositório cada.

## Instalação

```
git clone https://github.com/LoganMerazzi/omarchy-tweaks ~/Projects/omarchy-tweaks
~/Projects/omarchy-tweaks/install.sh
```

O `install.sh` liga os scripts de `bin/` em `~/.local/bin` e acrescenta uma
linha no `~/.config/hypr/bindings.lua` que carrega `hypr/bindings.lua` daqui
(faz backup antes). Pode rodar de novo sem duplicar. Para desfazer:
`./install.sh --uninstall`.

## O que vem

### Super + Ctrl + G: ir pro jogo

Trocou de workspace com um jogo aberto e perdeu ele de vista? `Super + Ctrl + G`
vai direto pro jogo, em qualquer workspace, e coloca ele por cima da Steam.
Sem jogo aberto, vai pra janela da Steam; com a Steam fechada, abre ela.

Funciona com qualquer janela que o Omarchy marca com a tag `game` (jogos via
Proton, jogos nativos da Steam, RetroArch, Minecraft…).

### `instrument-audio`: microfone de instrumento só durante o jogo

Jogos de guitarra como o Rocksmith+ escutam o microfone padrão. Este wrapper
troca o microfone padrão pra entrada de instrumento da sua interface de áudio
enquanto o jogo roda, e volta pro anterior quando você fecha.

Descubra o nome da entrada com `pactl list short sources` e coloque nas
opções de inicialização do jogo na Steam (Propriedades → Geral):

```
INSTRUMENT_SOURCE='Scarlett_Solo.*Mic2' instrument-audio %command%
```

`INSTRUMENT_SOURCE` é uma regex. Se a entrada não for encontrada, o jogo abre
normalmente com o microfone atual e aparece uma notificação.

## Veja também

- [omarchy-vitrola](https://github.com/LoganMerazzi/omarchy-vitrola): toca-discos do Spotify (`Super + Shift + M`)
- [omarchy-tarefas](https://github.com/LoganMerazzi/omarchy-tarefas): lista de pendências na barra (`Ctrl + Alt + T`)

## Licença

MIT
