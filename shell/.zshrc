# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Prompt is overridden by Starship below; keep a clean fallback if starship isn't installed.
ZSH_THEME="robbyrussell"

plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

if [ -f "$ZSH/oh-my-zsh.sh" ]; then
  source "$ZSH/oh-my-zsh.sh"
fi

# Deduplicated PATH entries
typeset -U path PATH
[ -d "$HOME/.local/bin" ] && path=("$HOME/.local/bin" $path)
[ -d "/usr/local/go/bin" ] && path=($path "/usr/local/go/bin")
export PATH

# fzf + fd (supports both `fd` on Fedora/Arch and `fdfind` on Debian/Ubuntu)
if command -v fzf >/dev/null 2>&1; then
  source <(fzf --zsh)
fi

if command -v fd >/dev/null 2>&1; then
  _FD_BIN="fd"
elif command -v fdfind >/dev/null 2>&1; then
  _FD_BIN="fdfind"
fi

if [ -n "${_FD_BIN:-}" ]; then
  export FZF_DEFAULT_COMMAND="$_FD_BIN --type f --strip-cwd-prefix --follow --exclude '*.log' --exclude '*.dump'"
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  export FZF_ALT_C_COMMAND="$_FD_BIN --type d --strip-cwd-prefix --follow --exclude '*.log' --exclude '*.dump'"
  alias fzfa="FZF_DEFAULT_COMMAND=\"$_FD_BIN --type f --strip-cwd-prefix --hidden --follow --exclude .git --exclude .local --exclude .claude --exclude .cache --exclude '*.log' --exclude '*.dump'\" fzf"
fi
unset _FD_BIN

# Runtime manager & prompt
if command -v mise >/dev/null 2>&1; then
  eval "$(mise activate zsh)"
elif [ -x "$HOME/.local/bin/mise" ]; then
  eval "$("$HOME/.local/bin/mise" activate zsh)"
fi

if command -v uv >/dev/null 2>&1; then
  eval "$(uv generate-shell-completion zsh)"
fi

if command -v uvx >/dev/null 2>&1; then
  eval "$(uvx --generate-shell-completion zsh)"
fi

if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

# Compile and run a Java solution, optionally inside a problem directory.
runjava() {
  if (( $# > 1 )); then
    print -u2 -- 'Usage: runjava [directory]'
    return 2
  fi

  local problem_dir="${1:-.}"
  if [[ ! -d "$problem_dir" ]]; then
    print -u2 -- "runjava: directory not found: $problem_dir"
    return 2
  fi

  (
    cd -- "$problem_dir" || exit
    if [[ ! -f Main.java ]]; then
      print -u2 -- "runjava: Main.java not found in $PWD"
      exit 2
    fi
    if [[ ! -f input.txt ]]; then
      print -u2 -- "runjava: input.txt not found in $PWD"
      exit 2
    fi
    javac Main.java && java Main < input.txt
  )
}

# Machine-local overrides (untracked)
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"
