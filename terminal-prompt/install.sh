#!/usr/bin/env bash
# Install into a dedicated directory without replacing other Starship configs.
set -eu
src=$(cd "$(dirname "$0")" && pwd)
dest="$HOME/.config/terminal-prompt"
mode=${1:-}
case "$mode" in
    bash-login)
        startup="$HOME/.bash_profile"
        for candidate in "$HOME/.bash_profile" "$HOME/.bash_login" "$HOME/.profile"; do
            if [ -r "$candidate" ] && [ -f "$candidate" ]; then
                startup="$candidate"
                break
            fi
        done
        checker=bash ;;
    bash) startup="$HOME/.bashrc"; checker=bash ;;
    zsh) startup="${ZDOTDIR:-$HOME}/.zshrc"; checker=zsh ;;
    *) printf 'Usage: bash install.sh {bash-login|bash|zsh}\n' >&2; exit 2 ;;
esac
command -v starship >/dev/null
command -v "$checker" >/dev/null
hook='[ -r "$HOME/.config/terminal-prompt/shell-init.sh" ] && . "$HOME/.config/terminal-prompt/shell-init.sh"'
for path in "$dest" "$dest/starship.toml" "$dest/shell-init.sh" "$startup"; do
    if [ -L "$path" ]; then
        printf 'Refusing to modify symlink: %s\n' "$path" >&2
        exit 1
    fi
done
if [ -e "$startup" ]; then
    "$checker" -n "$startup"
    if grep -Eq 'starship[[:space:]]+init' "$startup" && ! grep -Fxq "$hook" "$startup"; then
        printf 'Existing Starship init in %s; review it before adding another.\n' "$startup" >&2
        exit 1
    fi
fi
"$checker" -n "$src/shell-init.sh"
backup=$(mktemp -d "$HOME/.terminal-prompt-backup.XXXXXX")
printf '%s\n' "$startup" > "$backup/startup-path"
printf 'Backup: %s\n' "$backup"
for file in starship.toml shell-init.sh; do
    if [ -e "$dest/$file" ]; then cp -p "$dest/$file" "$backup/$file"; fi
done
if [ -e "$startup" ]; then cp -p "$startup" "$backup/startup"; fi
mkdir -p "$dest" "$(dirname "$startup")"
cp "$src/starship.toml" "$dest/starship.toml"
cp "$src/shell-init.sh" "$dest/shell-init.sh"
if [ ! -e "$startup" ] || ! grep -Fxq "$hook" "$startup"; then
    printf '\n# Tokyo Warm terminal prompt\n%s\n' "$hook" >> "$startup"
fi
"$checker" -n "$startup"
printf 'Configured: %s\nOpen a new terminal; retain the old window for rollback.\n' "$startup"
