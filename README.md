# Dotfiles (Niri + DMS & Dev Stack)

Managed with **GNU Stow** using `--no-folding` so Stow symlinks individual
tracked files without turning shared config directories (e.g., `~/.config/Code/User`,
`~/.config/git`, `~/.config/niri`) into symlinks.

Base compositor/shell configs are managed by **Niri + DMS** (`dms setup` and
`dux-greeter`); this repo tracks only custom overrides and dev/terminal tooling.

## Prerequisites (Fedora)

```sh
sudo dnf install stow git zsh fzf fd-find ripgrep gh tmux \
  neovim tree-sitter-cli gcc gcc-c++ make curl unzip \
  clang clang-tools-extra golang nodejs nodejs-npm \
  java-25-openjdk-devel uv fcitx5 fcitx5-unikey fcitx5-configtool
```

- **Niri + DMS**: Run `dms setup` (or `dms setup headless --compositor niri --force --stock-binds`)
  to deploy base DMS configs, and `sudo dnf install dux-greeter && sudo dms-greeter enable && dms-greeter sync`
  (plus `sudo systemctl disable sddm && sudo systemctl enable greetd`) for the login screen.
- **Neovim**: requires **0.12+** (uses built-in `vim.pack`), a **Nerd Font**
  (`IosevkaTerm Nerd Font Mono`), and `tree-sitter` CLI.
- **Shell stack**: Oh My Zsh (`~/.oh-my-zsh`) + `zsh-autosuggestions` +
  `zsh-syntax-highlighting`, `starship`, `mise`.
- **Tmux**: TPM (`~/.tmux/plugins/tpm`).

Back up and move conflicting target files aside before stowing any package.

## Apply Packages

Always dry-run with `--simulate` first and use `--no-folding`:

```sh
cd ~/dotfiles
stow --simulate --verbose --no-folding --target="$HOME" <pkg> &&
  stow --verbose --no-folding --target="$HOME" <pkg>
```

### `niri` (Custom Niri + DMS overrides)

Applies only custom additions on top of default `dms setup`:
- `~/.config/niri/custom.kdl`: sets `SHELL "/usr/bin/zsh"` (for `greetd`) and
  `XMODIFIERS "@im=fcitx"`, autostarts `fcitx5 -d`, enables transparency + Niri
  `background-effect` blur for `foot`/`footclient`, maps `Mod+VolumeUp/Down` to
  DMS brightness control, and includes `dms/windowrules.kdl`. Add
  `include optional=true "custom.kdl"` at the end of `~/.config/niri/config.kdl`.
- `~/.config/environment.d/20-fcitx5.conf`: sets `XMODIFIERS=@im=fcitx` for
  systemd user services (e.g., DMS-launched XWayland apps).
- `~/.config/autostart/{nm-applet,blueman}.desktop`: hides duplicate tray applets
  under Niri (`NotShowIn=niri;`) since DMS provides network & Bluetooth controls.

### `foot`

Applies `~/.config/foot/foot.ini` (`IosevkaTerm Nerd Font Mono`, DMS `dank-colors.ini`
include, `alpha=0.80` + `alpha-mode=matching` + `blur=yes`, scrollback, cursor).

### `shell` (Zsh, Starship, Mise, uv, Profile)

Applies `~/.zshrc`, `~/.zshenv`, `~/.zprofile` (`mise` shims for login shells),
`~/.profile`, `~/.config/starship.toml`, `~/.config/mise/config.toml`,
`~/.config/uv/uv.toml` (`python-preference = "only-managed"`), and
`~/.config/environment.d/10-shell.conf` (`SHELL=/usr/bin/zsh`, XDG Go paths, and
`mise` shims + `~/.local/bin` on `PATH` for systemd/GUI apps). Supports untracked
`~/.zshrc.local` and `~/.config/mise/config.local.toml` for host-specific overrides.

### `tmux`

Applies `~/.config/tmux/tmux.conf` (`tmux-256color` + `foot*` RGB `terminal-features`,
bottom status bar, `Alt+hjkl` vim-tmux-navigator, clipboard passthrough, TPM).

### `git`

Applies `~/.gitconfig` (with `~/.gitconfig.local` include), `~/.config/git/ignore`,
and `~/.git-hooks/commit-msg` (normalizes AI attribution lines to `Assisted-by: AI`,
enforces concise single-line AI commits, and chains to repo-local `commit-msg` hooks).

### `agents` (AI coding agents)

Applies global commit rules (`~/.config/ai/commit-rules.md`, symlinked to
`~/.claude/CLAUDE.md`, `~/.gemini/config/AGENTS.md`, `~/.gemini/GEMINI.md`, and
`~/.codex/AGENTS.md`), Claude Code `~/.claude/settings.json` (`attribution` +
`PreToolUse` hook), Antigravity `~/.gemini/config/hooks.json` (`PreToolUse` hook),
and the shared validator `~/.local/bin/ai-commit-guard`.

### `nvim`

Applies `~/.config/nvim/`. Accept plugin prompts on first launch; use `:Mason`
for LSPs/debuggers (e.g., `:MasonInstall codelldb`) and `:checkhealth` to inspect
dependencies.

### `cpp` (clang-format + clangd)

Applies `~/.clang-format` (Google style, 100-column limit) and
`~/.config/clangd/config.yaml`.

### `vscode`

Applies `~/.config/Code/User/settings.json`.
