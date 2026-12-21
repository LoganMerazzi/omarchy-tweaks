-- omarchy-tweaks: atalhos. Carregado pelo ~/.config/hypr/bindings.lua
-- (o install.sh adiciona a linha do dofile).

local bin = os.getenv("HOME") .. "/.local/bin/"

-- Super+Ctrl+G: vai pro jogo aberto; senão pra Steam (abrindo se preciso).
o.bind("SUPER + CTRL + G", "Ir pro jogo / Steam", bin .. "game-focus")
