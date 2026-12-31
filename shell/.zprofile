# Expose mise shims to login shells, SSH/TTY sessions, and GUI/IDE launchers.
if command -v mise >/dev/null 2>&1; then
  eval "$(mise activate zsh --shims)"
elif [ -x "$HOME/.local/bin/mise" ]; then
  eval "$("$HOME/.local/bin/mise" activate zsh --shims)"
fi
