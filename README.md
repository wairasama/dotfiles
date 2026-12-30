# Kitsune — Fedora Workstation

Personal Linux workstation configuration managed through
chezmoi, Git and GitHub.

Designed around minimalism, modularity, maintainability
and reproducibility.

## System

| Component | Software |
|---|---|
| Hardware | Lenovo ThinkPad T480s |
| Operating System | Fedora 45 |
| Desktop Environment | KDE Plasma |
| Display Protocol | Wayland |
| Package Manager | DNF |
| Terminal | Alacritty |
| Shell | Zsh |
| Prompt | Starship |
| Editor | Neovim |
| Font | Hack Nerd Font Mono |
| Theme | Catppuccin Mocha |
| Dotfile Manager | chezmoi |

## Terminal Utilities

| Application | Purpose |
|---|---|
| eza | Directory listings |
| bat | File viewing |
| fd | File searching |
| ripgrep | Content searching |
| fzf | Interactive fuzzy finding |
| zoxide | Intelligent directory navigation |

## Repository Structure

- dot_config/alacritty — Terminal configuration
- dot_config/git — Git configuration
- dot_config/nvim — Neovim configuration
- dot_config/zsh — Modular shell configuration
- dot_config/starship.toml — Prompt configuration
- dot_zshenv — Zsh configuration directory
- scripts/install-fedora.sh — Installation script
- scripts/doctor.sh — Workstation diagnostics

## Fresh Installation

Install prerequisites:

```bash
sudo dnf install git chezmoi curl openssh-clients
```

Configure GitHub SSH authentication before cloning.

Retrieve the repository:

```bash
chezmoi init git@github.com:wairasama/dotfiles.git
```

Review and execute the installation script:

```bash
cd ~/.local/share/chezmoi
less scripts/install-fedora.sh
bash scripts/install-fedora.sh
```

Set the default shell after checking /etc/shells:

```bash
chsh -s "$(command -v zsh)"
```

Log out and back in.

Launch Neovim and confirm plugin installation:

```bash
nvim
```

Verify the installation:

```bash
doctor
```

## Zsh Modules

| Module | Responsibility |
|---|---|
| 00-exports | Environment and history |
| 10-aliases | Command shortcuts |
| 20-functions | Shell functions |
| 30-completion | Completion |
| 35-navigation | FZF and Zoxide |
| 40-plugins | Autosuggestions |
| 50-prompt | Starship |
| 99-highlighting | Syntax highlighting |

## Everyday Commands

| Command | Action |
|---|---|
| dots | Enter dotfiles repository |
| config | Enter configuration directory |
| doctor | Run workstation diagnostics |
| reload | Restart Zsh |
| update | Update Fedora packages |
| l | List directory |
| ll | Detailed directory listing |
| la | Include hidden files |
| lt | Directory tree |
| gs | Git status |
| gd | Git diff |
| gl | Git history |
| zi | Interactive directory navigation |

## Maintenance

Review configuration differences:

```bash
chezmoi status
chezmoi diff
```

Deploy configuration changes:

```bash
chezmoi apply
```

Track a modified configuration file:

```bash
chezmoi re-add ~/.config/starship.toml
```

Commit reviewed changes:

```bash
dots
git status
git add <file>
git commit -m "Describe configuration changes"
git push
```

## Design Principles

- Prefer native Fedora packages.
- Follow XDG directory conventions where practical.
- Maintain modular configuration files.
- Preserve traditional Linux commands.
- Keep runtime data separate from configuration.
- Keep personal authentication credentials and SSH keys
  outside version control.
- Avoid unnecessary dependencies.

## Restoration Scope

The bootstrap script restores the terminal environment
and its dependencies.

SSH credentials, personal documents, virtual machines,
Steam installations and KDE desktop preferences require
separate setup or backups.

## Planned Improvements

- KVM/QEMU virtualisation
- Kali Linux virtual machine
- KDE Plasma customisation
- Global keyboard shortcuts
- Desktop configuration backups
- Clean installation testing

