# Source only from an interactive Bash or Zsh startup file.
case $- in *i*) ;; *) return ;; esac

export STARSHIP_CONFIG="$HOME/.config/terminal-prompt/starship.toml"
export VIRTUAL_ENV_DISABLE_PROMPT=1

# Native macOS BSD ls; retain the other file-type colors.
if [ "$(uname -s)" = Darwin ]; then
    export CLICOLOR=1
    case ${LSCOLORS:-} in
        ??*) LSCOLORS="ex${LSCOLORS#??}" ;;
        *) LSCOLORS=exfxcxdxbxegedabagacad ;;
    esac
    export LSCOLORS
fi

if command -v starship >/dev/null 2>&1; then
    if [ -n "${BASH_VERSION:-}" ]; then
        eval "$(starship init bash)"
    elif [ -n "${ZSH_VERSION:-}" ]; then
        eval "$(starship init zsh)"
    fi
fi
