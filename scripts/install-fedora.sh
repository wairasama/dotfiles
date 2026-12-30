#!/usr/bin/env bash

# =====================================================
# Fedora KDE Workstation Bootstrap
# Author: Hilton Jordaan
# =====================================================

set -euo pipefail

cd "$(dirname "$0")/.."
source_dir=$PWD

export PATH="$HOME/.local/bin:$PATH"

# =====================================================
# Fedora Packages
# =====================================================

echo "Installing Fedora packages..."

sudo dnf install \
    git \
    chezmoi \
    alacritty \
    zsh \
    zsh-autosuggestions \
    zsh-syntax-highlighting \
    neovim \
    wl-clipboard \
    eza \
    bat \
    fd-find \
    ripgrep \
    fzf \
    zoxide \
    fontconfig \
    tar \
    xz

# =====================================================
# Verify Chezmoi Repository
# =====================================================

if [[ "$(chezmoi source-path)" != "$source_dir" ]]; then
    echo "Run this from your active chezmoi repository."
    exit 1
fi

# =====================================================
# Temporary Workspace
# =====================================================

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

mkdir -p "$HOME/.local/bin"

# =====================================================
# Starship
# =====================================================

if ! command -v starship >/dev/null 2>&1; then
    echo "Installing Starship..."

    curl -fsSL https://starship.rs/install.sh \
        -o "$tmp/starship.sh"

    sh "$tmp/starship.sh" \
        --bin-dir "$HOME/.local/bin"
else
    echo "Starship already installed."
fi

# =====================================================
# Hack Nerd Font Mono
# =====================================================

if ! fc-list : family | grep -Fi "Hack Nerd Font Mono" >/dev/null; then

    echo "Installing Hack Nerd Font Mono..."

    fonts="$HOME/.local/share/fonts/HackNerdFont"

    mkdir -p "$fonts"

    curl -fL \
        https://github.com/ryanoasis/nerd-fonts/releases/latest/download/Hack.tar.xz \
        -o "$tmp/Hack.tar.xz"

    tar -xf "$tmp/Hack.tar.xz" \
        -C "$fonts" \
        --wildcards '*Mono*.ttf'

    fc-cache -f "$fonts"
else
    echo "Hack Nerd Font Mono already installed."
fi

# =====================================================
# Configuration Deployment
# =====================================================

targets=(
    "$HOME/.zshenv"
    "$HOME/.config/git/config"
    "$HOME/.config/zsh"
    "$HOME/.config/starship.toml"
    "$HOME/.config/alacritty"
    "$HOME/.config/nvim"
)

echo "Reviewing configuration changes..."

chezmoi diff "${targets[@]}"

read -rp "Apply these dotfiles? [y/N] " answer

if [[ $answer == [yY] ]]; then
    chezmoi apply --exclude=scripts "${targets[@]}"
else
    echo "Configuration deployment skipped."
    exit 0
fi

# =====================================================
# Completion
# =====================================================

echo
echo "Workstation bootstrap complete."
echo
echo "Remaining steps:"
echo "1. Set Zsh as your login shell if necessary."
echo "2. Open Neovim and confirm plugin installation."
echo "3. Log out and back in."
