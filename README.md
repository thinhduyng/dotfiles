# Dotfiles

## Prerequisites

Main tools (Debian):

```sh
sudo apt update
sudo apt install stow

# i3 desktop, wallpaper, notifications, and shortcuts
sudo apt install i3-wm i3status py3status kitty suckless-tools picom feh dunst \
  playerctl brightnessctl maim xclip libnotify-bin

# Neovim search and plugin tools
sudo apt install git fzf ripgrep build-essential curl unzip
```

Neovim requires **0.12+**, a Nerd Font,
and the `tree-sitter` CLI. Install language runtimes and formatters as needed.

Back up and move conflicting target files aside before applying either package.

## Apply i3

```sh
cd ~/dotfiles
stow --simulate --verbose --target="$HOME" i3 &&
  stow --verbose --target="$HOME" i3
```

Log out and select i3 at login; in an existing i3 session, press
`Mod+Shift+r` to restart. Adjust the HP display profile, DPI, and hardware
settings for other machines.

## Apply Neovim

```sh
cd ~/dotfiles
stow --simulate --verbose --target="$HOME" nvim &&
  stow --verbose --target="$HOME" nvim &&
  nvim
```

Accept plugin installation prompts on first launch; use `:Mason` for language
servers/debuggers (e.g., `:MasonInstall codelldb` for C/C++) and `:checkhealth`
to inspect missing dependencies.

## Apply C/C++ (clang-format + clangd)

Applies `~/.clang-format` (Google style, 100-column limit) and
`~/.config/clangd/config.yaml` (C++ Core Guidelines, modernize, bugprone, and
performance checks):

```sh
cd ~/dotfiles
stow --simulate --verbose --target="$HOME" cpp &&
  stow --verbose --target="$HOME" cpp
```

## Apply Shell (Zsh, Bash, Starship)

Applies `~/.zshrc`, `~/.zshenv`, `~/.bashrc`, `~/.profile`, and
`~/.config/starship.toml`:

```sh
cd ~/dotfiles
stow --simulate --verbose --target="$HOME" shell &&
  stow --verbose --target="$HOME" shell
```

## Apply Kitty

Applies `~/.config/kitty/` (`kitty.conf` and Catppuccin theme files):

```sh
cd ~/dotfiles
stow --simulate --verbose --target="$HOME" kitty &&
  stow --verbose --target="$HOME" kitty
```

## Apply Tmux

Applies `~/.tmux.conf` and `~/.config/tmux/tmux.conf`:

```sh
cd ~/dotfiles
stow --simulate --verbose --target="$HOME" tmux &&
  stow --verbose --target="$HOME" tmux
```

## Apply Git

Applies `~/.gitconfig`, `~/.config/git/` (`ignore`, `attributes`), and
`~/.git-hooks/commit-msg`:

```sh
cd ~/dotfiles
stow --simulate --verbose --target="$HOME" git &&
  stow --verbose --target="$HOME" git
```

## Apply VS Code

Applies `~/.config/Code/User/settings.json`:

```sh
cd ~/dotfiles
stow --simulate --verbose --target="$HOME" vscode &&
  stow --verbose --target="$HOME" vscode
```
