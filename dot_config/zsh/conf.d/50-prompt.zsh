# =====================================================
# Prompt
# =====================================================

if command -v starship >/dev/null 2>&1; then
    eval "$(starship init zsh)"
else
    PROMPT='%F{magenta}%n%f@%F{blue}%m%f %F{cyan}%~%f
%F{green}❯%f '
fi
