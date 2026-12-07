export EDITOR='nvim'
export VISUAL='nvim'
# Skip global compinit to speed up startup (it's called in .zshrc)
export skip_global_compinit=1

### XDG Base Directory
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"

### Settings
export DFT_TAB_WIDTH=2

### Zsh Function Path

# Resolve the real directory of this script (handling symlinks)
export ZSH_CONFIG_DIR=${${(%):-%x}:A:h}

# Add custom functions directory to fpath
fpath=("$ZSH_CONFIG_DIR/functions" $fpath)

### Paths

# Use zsh path array for cleaner management and deduplication
typeset -aU path

# Prepend important local bins only if they exist; append mise shims as fallback for non-interactive shells
path=(
    "$HOME/.local/bin"(N)
    "/snap/bin"(N)
    $path[@]
    "$XDG_DATA_HOME/mise/shims"(N)
)

### Environment & Source

# Cargo
[ -f "$HOME/.cargo/env" ] && source "$HOME/.cargo/env"

# FZF: ANSI colors only so the terminal theme decides light/dark
export FZF_DEFAULT_OPTS="\
--color=16,bg:-1,bg+:-1,fg+:green:bold \
--color=hl:yellow,hl+:yellow:bold,pointer:green,marker:green \
--color=prompt:green,info:cyan,spinner:green,header:cyan,border:blue"

### Zsh Cache
export ZSH_CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/zsh-config"
[[ ! -d "$ZSH_CACHE_DIR" ]] && mkdir -p "$ZSH_CACHE_DIR"

### Local machine-specific overrides
[ -f "$HOME/.zshenv.local" ] && source "$HOME/.zshenv.local"
