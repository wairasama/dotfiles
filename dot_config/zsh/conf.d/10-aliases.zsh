# =====================================================
# Navigation
# =====================================================

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias home='cd ~'
alias config='cd ~/.config'
alias dots='cd ~/.local/share/chezmoi'

# =====================================================
# Directory Listing
# =====================================================

if command -v eza >/dev/null 2>&1; then
    alias l='eza --icons --group-directories-first'
    alias ll='eza -lh --icons --git --group-directories-first'
    alias la='eza -lah --icons --git --group-directories-first'
    alias lt='eza --tree --icons --level=2'
else
    alias l='ls -CF'
    alias ll='ls -lh'
    alias la='ls -lah'
fi

# =====================================================
# Fedora
# =====================================================

alias update='sudo dnf upgrade --refresh'

# =====================================================
# Git
# =====================================================

alias gs='git status'
alias gd='git diff'
alias gl='git log --oneline --graph --decorate'

# =====================================================
# Shell
# =====================================================

alias reload='exec zsh'
alias c='clear'

# =====================================================
# Workstation Diagnostics
# =====================================================

alias doctor='bash "$HOME/.local/share/chezmoi/scripts/doctor.sh"'
