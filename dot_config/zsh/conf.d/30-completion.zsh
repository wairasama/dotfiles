# =====================================================
# Completion
# =====================================================

autoload -Uz compinit

compinit -d "$XDG_CACHE_HOME/zsh/zcompdump-$ZSH_VERSION"

# Interactive completion menu
zstyle ':completion:*' menu select

# Case-insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# Use existing directory colours
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# =====================================================
# Keyboard Navigation
# =====================================================

bindkey -e

bindkey '^[[A' history-beginning-search-backward
bindkey '^[[B' history-beginning-search-forward
bindkey '^[OA' history-beginning-search-backward
bindkey '^[OB' history-beginning-search-forward
