# Hyprland setup (separate stow folder)

Completely separate from the Sway setup in the parent folder: own config,
scripts, wallpaper, Waybar, SwayNC, wofi, wob and swaylock files.

| package  | links to               |
|----------|------------------------|
| hypr     | ~/.config/hypr         (config, scripts/, hellenic.jpg) |
| waybar   | ~/.config/waybar       |
| swaync   | ~/.config/swaync       |
| wofi     | ~/.config/wofi         |
| wob      | ~/.config/wob          |
| swaylock | ~/.config/swaylock     |

Shared with Sway (not desktop-specific, stay stowed from ../):
nvim kitty tmux shell gtk fontconfig btop lazygit

## Use Hyprland
    cd ~/.dotfiles && stow -D sway waybar swaync wofi wob swaylock sov wcp
    cd ~/.dotfiles/hyprland && stow -v hypr waybar swaync wofi wob swaylock

## Back to Sway
    cd ~/.dotfiles/hyprland && stow -D hypr waybar swaync wofi wob swaylock
    cd ~/.dotfiles && stow -v sway waybar swaync wofi wob swaylock

The .stowrc here sets --target=~ (otherwise stow would link into ~/.dotfiles).
