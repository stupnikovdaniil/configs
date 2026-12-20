# Tokyo Warm — двухстрочный prompt

Переносимая конфигурация Starship для Bash и Zsh на Linux и macOS. Показывает пользователя и hostname, путь, Git status, Python/Conda, Node.js, Kubernetes, AWS, Terraform, Docker context, фоновые задачи, длительность и код ошибки при наличии контекста. Root и ошибки выделены красным.

[English](README.md)

## Установка

Установить Git и [Starship](https://starship.rs/guide/#installation) на целевой машине. В локальном терминале выбрать JetBrainsMono Nerd Font Mono (включая SSH), фон `#1A1B26`, ANSI Blue `#7AA2F7`.

```sh
git clone https://github.com/stupnikovdaniil/configs.git ~/public-configs
cd ~/public-configs/terminal-prompt
STARSHIP_CONFIG="$PWD/starship.toml" bash --noprofile --norc -i
# В тестовой оболочке:
eval "$(starship init bash)"
```

Выйти из тестовой оболочки. Для постоянной установки выбрать соответствующий режим:

```sh
bash ~/public-configs/terminal-prompt/install.sh bash
```

Для login Bash использовать `bash-login`, для Zsh — `zsh`. Установщик создаёт резервную копию, проверяет синтаксис, отказывается изменять symlinks и файл с обнаруженной прямой инициализацией Starship. Не закрывать исходную оболочку до проверки новой. Для обновления выполнить `git pull --ff-only` и повторить установку.

## Проверка и откат

Проверить `false`, `sleep 3`, `starship explain`, `starship timings` и Git status во временном репозитории. Установщик выводит путь к резервной копии. В `startup-path` указан изменённый startup-файл; восстановить его из `startup`, если он сохранён, иначе удалить только добавленный hook и комментарий. Восстановить сохранённые файлы конфигурации при наличии. Открыть новую оболочку для проверки.

## Ограничения

Практический тест на Linux пока не подтверждён. Длинные строки могут переноситься. Индикаторы контекста не являются механизмом защиты от ошибочных операций. Персональные aliases задаются локально. Установщик не устанавливает Starship и шрифты. На production не применять без проверки.

Документация: https://starship.rs/config/ · https://www.nerdfonts.com/cheat-sheet
