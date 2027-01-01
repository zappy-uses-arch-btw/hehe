HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_REDUCE_BLANKS
setopt SHARE_HISTORY

setopt AUTO_CD
setopt INTERACTIVE_COMMENTS
unsetopt BEEP

autoload -Uz compinit
if [[ -n ~/.zcompdump(#qN.mh+24) ]]; then
    compinit
else
    compinit -C
fi
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

bindkey -e
bindkey '^[[H'  beginning-of-line        # Home
bindkey '^[[F'  end-of-line              # End
bindkey '^[[3~' delete-char              # Delete
bindkey '^[[1;5C' forward-word           # Ctrl + Right
bindkey '^[[1;5D' backward-word          # Ctrl + Left
bindkey '^[[Z'  reverse-menu-complete    # Shift + Tab

autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' formats ' %F{#7a5c64}(%F{#ff758f}%b%F{#7a5c64})%f'
setopt PROMPT_SUBST

PROMPT='%B%K{#dc143c}%F{#f2e6e9} %n %f%k%b %F{#f5d0a9}%~%f${vcs_info_msg_0_} %B%F{#ff3b5c}#%f%b '

#eza theme
export COLORTERM=truecolor

alias ls='eza --icons --group-directories-first'
alias ll='eza -lh --icons --git --group-directories-first'
alias la='eza -lha --icons --git --group-directories-first'
alias lt='eza --tree --level=2 --icons --group-directories-first'
alias grep='grep --color=auto'
alias update='sudo pacman -Syu'
alias clean='sudo pacman -Rns $(pacman -Qtdq) 2>/dev/null || echo "No orphans"'
alias pacs='sudo pacman -Sys'
alias paci='sudo pacman -Sy'
alias v='nvim'
alias cat='bat --paging=never'
export MANPAGER="sh -c 'col -bx | bat -l man -p'"

if [[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
    ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#7a5c64'
    ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20
    source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

if [[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
    source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
    ZSH_HIGHLIGHT_STYLES[command]='fg=#ff758f,bold'
    ZSH_HIGHLIGHT_STYLES[alias]='fg=#ff758f,bold'
    ZSH_HIGHLIGHT_STYLES[builtin]='fg=#ff3b5c,bold'
    ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#dc143c,underline'
    ZSH_HIGHLIGHT_STYLES[path]='fg=#f2e6e9,underline'
fi

# --- fzf (Pure Crimson & Charcoal Theme + Keybindings) ---
export FZF_DEFAULT_OPTS="\
  --height=45% \
  --layout=reverse \
  --border=sharp \
  --margin=1,0 \
  --prompt='> ' \
  --pointer='▶' \
  --marker='✓' \
  --color=bg:#0f0b0d,bg+:#1f1216,fg:#f2e6e9,fg+:#ffffff \
  --color=hl:#ff758f,hl+:#ff3b5c,info:#f5d0a9,marker:#6ca15a \
  --color=prompt:#ff3b5c,spinner:#ff758f,pointer:#ff3b5c,header:#7a5c64 \
  --color=border:#2e161d,gutter:#0f0b0d"

# Use fd for fast file/directory search (skips .git & ignored files)
if command -v fd >/dev/null 2>&1; then
    export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
fi

# Live syntax-highlighted file preview on Ctrl+T using bat
export FZF_CTRL_T_OPTS="--preview 'bat --style=numbers --color=always --line-range :150 {} 2>/dev/null || eza --icons --color=always {}'"

# Clean history search on Ctrl+R (no preview pane needed)
export FZF_CTRL_R_OPTS="--sort --exact"

# Load Arch Linux fzf keybindings & completion
source /usr/share/fzf/key-bindings.zsh
source /usr/share/fzf/completion.zsh

