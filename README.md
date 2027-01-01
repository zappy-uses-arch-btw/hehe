This are my dotfiles! for my setup \
not in any ones liking so go back if you came finding some good looking ones

Deps=>
```text
All folders contains README.md with dependencies in it check them :)
```
Fonts=> \
```text
Sway     : Terminus,JetBrains Mono,Font Awesome 7 
Mango    : JetBrainsMono Nerd Font 
Hyprland : CaskaydiaCove Nerd Font 
x11      : CaskaydiaCove Nerd Font
oxwm     : CaskaydiaCove Nerd Font
```
Icon Pack=> Papirus Icon Theme, Tela Circle Icon theme

Theme=>
```text
Sway(fuzzel,foot,i3status-rust,sway)        : Tokyo Night 
Mango                                       : Default Config 
Hyprland(fuzzel,foot,hyprland,zsh,starship) : Catppuccin-Macchiato
x11(rofi,alacritty)                         : Catppuccin-Macchiato
oxwm                                        : Custom Crimson theme
```

Chaotic-aur:
```sh
sudo pacman-key --recv-key EF925EA60F33D0CB85C44AD13056513887B78AEB --keyserver keyserver.ubuntu.com
sudo pacman-key --lsign-key EF925EA60F33D0CB85C44AD13056513887B78AEB

sudo pacman -U 'https://cdn-mirror.chaotic.cx/chaotic-aur/chaotic-keyring.pkg.tar.zst'
sudo pacman -U 'https://cdn-mirror.chaotic.cx/chaotic-aur/chaotic-mirrorlist.pkg.tar.zst'

#Add this at the bottom of /etc/pacman.conf
[chaotic-aur]
Include = /etc/pacman.d/chaotic-mirrorlist
```