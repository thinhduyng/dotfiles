# ~/.profile: executed by the command interpreter for login shells.

if [ -n "$BASH_VERSION" ] && [ -f "$HOME/.bashrc" ]; then
    . "$HOME/.bashrc"
fi

case ":$PATH:" in
    *":$HOME/bin:"*) ;;
    *) [ -d "$HOME/bin" ] && PATH="$HOME/bin:$PATH" ;;
esac

case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) [ -d "$HOME/.local/bin" ] && PATH="$HOME/.local/bin:$PATH" ;;
esac

if command -v mise >/dev/null 2>&1 || [ -x "$HOME/.local/bin/mise" ]; then
    _mise_shims="${XDG_DATA_HOME:-$HOME/.local/share}/mise/shims"
    case ":$PATH:" in
        *":$_mise_shims:"*) ;;
        *) PATH="$_mise_shims:$PATH" ;;
    esac
    unset _mise_shims
fi

export PATH

export GOPATH="${XDG_DATA_HOME:-$HOME/.local/share}/go"
export GOMODCACHE="${XDG_CACHE_HOME:-$HOME/.cache}/go/mod"
export GOBIN="$HOME/.local/bin"

[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"
