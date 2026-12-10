# --- History ---
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt APPEND_HISTORY SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_REDUCE_BLANKS

# --- Navigation & Quality of Life ---
setopt AUTO_CD
setopt INTERACTIVE_COMMENTS

# --- Fast Cached Autocompletion ---
autoload -Uz compinit
if [[ -n ${ZDOTDIR:-$HOME}/.zcompdump(#qN.mh+24) ]]; then
  compinit
else
  compinit -C
fi
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
# Colorize tab-completion menu to match terminal theme
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# --- Keybindings ---
bindkey -e
bindkey '^[[1;5C' forward-word                    # Ctrl + Right
bindkey '^[[1;5D' backward-word                   # Ctrl + Left
bindkey '^[[A' history-beginning-search-backward  # Up arrow prefix search
bindkey '^[[B' history-beginning-search-forward   # Down arrow prefix search
bindkey '^ ' autosuggest-accept                   # Ctrl + Space to accept suggestion

# --- Catppuccin Macchiato Theme for fzf ---
export FZF_DEFAULT_OPTS=" \
--color=bg+:#363a4f,bg:#24273a,spinner:#f4dbd6,hl:#ed8796 \
--color=fg:#cad3f5,header:#ed8796,info:#c6a0f6,pointer:#f4dbd6 \
--color=marker:#b7bdf8,fg+:#cad3f5,prompt:#c6a0f6,hl+:#ed8796 \
--color=selected-bg:#494d64 \
--multi"

# --- Modern Tool Integrations ---
eval "$(starship init zsh)"
eval "$(zoxide init zsh)"
source <(fzf --zsh)

# --- Aliases ---
alias ls='eza --icons --group-directories-first'
alias ll='eza -lah --icons --group-directories-first --git'
alias cat='bat --paging=never'
alias gs='git status -sb'
alias gd='git diff'
alias gl='git log --oneline --graph -n 15'
alias v='nvim'
alias paci='sudo pacman -Syu --needed'
alias sysu='paru -Syu'
alias pacr='sudo pacman -Rns'
alias pacs='sudo pacman -Sys'
# --- Arch Native Plugins ---
# Autosuggestions (Styled with Catppuccin Macchiato Overlay0)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#6e738d"
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# Syntax Highlighting (Must be sourced last)
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

