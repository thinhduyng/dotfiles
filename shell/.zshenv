typeset -U path PATH
[ -d "$HOME/.local/bin" ] && path=("$HOME/.local/bin" $path)
export PATH

export GOPATH="${XDG_DATA_HOME:-$HOME/.local/share}/go"
export GOMODCACHE="${XDG_CACHE_HOME:-$HOME/.cache}/go/mod"
export GOBIN="$HOME/.local/bin"

[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"
