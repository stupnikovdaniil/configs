# Tokyo Warm terminal prompt

Portable two-line Starship configuration for Bash and Zsh on Linux and macOS. Displays user/host, path, Git status, Python/Conda, Node.js, Kubernetes, AWS, Terraform, Docker context, jobs, duration and exit status when applicable. Root username and failures are highlighted in red.

[Русский](README.ru.md)

## Installation

Install Git and [Starship](https://starship.rs/guide/#installation) on the target host. Configure JetBrainsMono Nerd Font Mono in your local terminal, including SSH sessions. Suggested background: `#1A1B26`; ANSI blue: `#7AA2F7`.

```sh
git clone https://github.com/stupnikovdaniil/configs.git ~/public-configs
cd ~/public-configs/terminal-prompt
STARSHIP_CONFIG="$PWD/starship.toml" bash --noprofile --norc -i
# Inside the preview shell:
eval "$(starship init bash)"
```

Exit the preview shell. For persistent installation, choose the appropriate shell:

```sh
bash ~/public-configs/terminal-prompt/install.sh bash
```

Use `bash-login` for login Bash or `zsh` for Zsh instead. The installer saves backups, checks syntax, and refuses symlinks and directly detected existing Starship initialization. Keep the original shell open while testing a new one. To update, pull and rerun the installer.

## Validation and rollback

Check `false`, `sleep 3`, `starship explain`, `starship timings`, and Git status in a disposable repository. The installer prints its backup directory. Read `startup-path` there to identify the affected startup file; restore the backed-up `startup` if present, or remove only the added hook and comment. Restore previous managed files if backed up. Open a new shell to verify.

## Limitations

Linux runtime validation is pending. Long prompts may wrap. Context indicators are advisory, not access controls. Configure personal aliases locally. The installer does not install Starship or fonts. Test before applying to production.

References: https://starship.rs/config/ · https://www.nerdfonts.com/cheat-sheet
