#!/usr/bin/env bash

# =====================================================
# Fedora Workstation Diagnostics
# =====================================================

GREEN='\033[0;32m'
RED='\033[0;31m'
BLUE='\033[0;34m'
RESET='\033[0m'

missing=0

check_command() {
    if command -v "$1" >/dev/null 2>&1; then
        printf "${GREEN}[OK]${RESET} %s\n" "$1"
    else
        printf "${RED}[MISSING]${RESET} %s\n" "$1"
        missing=$((missing + 1))
    fi
}

check_path() {
    if [[ -e "$1" ]]; then
        printf "${GREEN}[OK]${RESET} %s\n" "$1"
    else
        printf "${RED}[MISSING]${RESET} %s\n" "$1"
        missing=$((missing + 1))
    fi
}

printf "${BLUE}\n=== SYSTEM ===${RESET}\n"

cat /etc/fedora-release
printf "Kernel: %s\n" "$(uname -r)"
printf "Desktop: %s\n" "${XDG_CURRENT_DESKTOP:-Unknown}"
printf "Session: %s\n" "${XDG_SESSION_TYPE:-Unknown}"
printf "Login shell: %s\n" "${SHELL:-Unknown}"

printf "${BLUE}\n=== APPLICATIONS ===${RESET}\n"

for tool in git chezmoi alacritty zsh starship nvim; do
    check_command "$tool"
done

printf "${BLUE}\n=== UTILITIES ===${RESET}\n"

for tool in eza bat fd rg fzf zoxide wl-copy wl-paste; do
    check_command "$tool"
done

printf "${BLUE}\n=== CONFIGURATION ===${RESET}\n"

check_path "$HOME/.zshenv"
check_path "$HOME/.config/zsh/.zshrc"
check_path "$HOME/.config/git/config"
check_path "$HOME/.config/starship.toml"
check_path "$HOME/.config/alacritty/alacritty.toml"
check_path "$HOME/.config/nvim/init.lua"

printf "${BLUE}\n=== ZSH PLUGINS ===${RESET}\n"

check_path "/usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
check_path "/usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

printf "${BLUE}\n=== FONTS ===${RESET}\n"

if fc-list : family | grep -Fi "Hack Nerd Font Mono" >/dev/null; then
    printf "${GREEN}[OK]${RESET} Hack Nerd Font Mono\n"
else
    printf "${RED}[MISSING]${RESET} Hack Nerd Font Mono\n"
    missing=$((missing + 1))
fi

printf "${BLUE}\n=== CHEZMOI ===${RESET}\n"

if command -v chezmoi >/dev/null 2>&1; then
    if changes=$(chezmoi status); then
        if [[ -z "$changes" ]]; then
            printf "${GREEN}[OK]${RESET} Dotfiles synchronised\n"
        else
            echo "Pending changes:"
            echo "$changes"
        fi
    else
        echo "Unable to check chezmoi status."
        missing=$((missing + 1))
    fi
fi

printf "${BLUE}\n=== SUMMARY ===${RESET}\n"

if (( missing == 0 )); then
    printf "${GREEN}All required components detected.${RESET}\n"
else
    printf "${RED}%d missing or failed checks.${RESET}\n" "$missing"
    exit 1
fi
