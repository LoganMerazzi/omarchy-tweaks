-- omarchy-tweaks: keybindings. Loaded from ~/.config/hypr/bindings.lua
-- (install.sh adds the dofile line).

local bin = os.getenv("HOME") .. "/.local/bin/"

-- Super+Ctrl+G: focus the open game; else Steam (starting it if needed).
o.bind("SUPER + CTRL + G", "Go to game / Steam", bin .. "game-focus")
