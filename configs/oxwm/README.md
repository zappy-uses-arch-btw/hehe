This is my Oxwm theme \
Crimson theme with tela icons and bibata cursors \
requires Chaotic-aur on arch linux \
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

Dependencies:
```sh
#Deps (pacman):
picom feh scrot rofi dunst libnotify lightdm lightdm-gtk-greeter lightdm-gtk-greeter-settings pipewire pipewire-pulse wireplumber brightnessctl ffmpeg xorg-xdpyinfo xclip alacritty ttf-cascadia-code-nerd zsh zsh-autosuggestions zsh-syntax-highlighting eza bat less fzf fd ripgrep btop neovim thunar lxappearance adw-gtk-theme tela-circle-icon-theme-red qt5ct qt6ct

#Deps (chaotic-aur):
i3lock-color bibata-cursor-theme-bin

#Deps (Aur):
oxwm-git
```