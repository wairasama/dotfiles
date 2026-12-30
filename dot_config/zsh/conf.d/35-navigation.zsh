# =====================================================
# FZF — Interactive Fuzzy Finder
# =====================================================

if command -v fzf >/dev/null 2>&1; then

    # Appearance — Catppuccin Mocha
    export FZF_DEFAULT_OPTS="
        --height=45%
        --layout=reverse
        --border=rounded
        --info=inline
        --color=bg+:#313244,bg:#1e1e2e
        --color=fg:#cdd6f4,fg+:#cdd6f4
        --color=hl:#f38ba8,hl+:#f38ba8
        --color=header:#f38ba8,info:#cba6f7
        --color=prompt:#cba6f7,pointer:#f5e0dc
        --color=marker:#b4befe,spinner:#f5e0dc
        --color=border:#6c7086
    "

    # Use fd for file discovery
    if command -v fd >/dev/null 2>&1; then
        export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
        export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
        export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'
    fi

    # File preview
    if command -v bat >/dev/null 2>&1; then
        export FZF_CTRL_T_OPTS="
            --preview 'bat --color=always --style=numbers --line-range=:300 -- {}'
            --preview-window=right:55%
        "
    fi

    # Directory preview
    if command -v eza >/dev/null 2>&1; then
        export FZF_ALT_C_OPTS="
            --preview 'eza --tree --level=2 --icons --color=always -- {}'
        "
    fi

    # Zsh integration
    source <(fzf --zsh)

fi

# =====================================================
# Zoxide — Smart Directory Navigation
# =====================================================

if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init zsh)"
fi
