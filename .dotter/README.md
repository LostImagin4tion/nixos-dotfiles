# Профили Dotter

[Dotter](https://github.com/SuperCuber/dotter/wiki/1.-Getting-Started) связывает файлы
в домашнем каталоге с их исходниками в этом репозитории. В [global.toml](global.toml)
заданы пути. Выбери один профиль для машины.

| Профиль | Программы |
| --- | --- |
| [nixos.toml](nixos.toml) | Только VS Code. Ghostty и Starship подключает Stow. |
| [macos.toml](macos.toml) | Ghostty, Fish, Starship и VS Code. Личный `~/.config/fish/config.fish` остаётся на месте. |

Перед первым применением прочитай [инструкцию для VS Code](../vscode/README.md).
После создания ссылок [post_deploy.sh](post_deploy.sh) запускает установку
недостающих расширений редактора. В режиме `--dry-run` скрипт не запускается.

## Первый запуск на NixOS

После активации системы выполни [команды для NixOS](../README.md#vs-code).

## Первый запуск на Mac

На Apple Silicon установи [VS Code через Nix](../vscode/README.md).
Остальные недостающие программы можно установить через
[Homebrew](https://brew.sh/). Оставь в командах только нужные пакеты.

```sh
brew install dotter fish starship
brew install --cask ghostty
```

Сначала проверь, какие ссылки будут созданы.

```sh
dotter --local-config .dotter/macos.toml --dry-run
```

Если есть конфликт, сравни файлы и сохрани свои правки до продолжения.
Dotter может пропустить занятый путь и создать остальные ссылки.
Не используй `--force` для проверки. Если Stow уже управляет этими путями,
оставь для каждого файла только один менеджер.

После успешной проверки примени профиль и открой Fish.

```sh
dotter --local-config .dotter/macos.toml
fish
```

В новом сеансе проверь приглашение Starship. Команда `exit` вернёт тебя
в прежнюю оболочку. Ghostty использует оболочку учётной записи.
Чтобы сделать Fish основной, следуй [инструкции Fish](https://fishshell.com/docs/current/index.html#default-shell).

Если Ghostty на Mac показывает другую тему, проверь
`~/Library/Application Support/com.mitchellh.ghostty/`. Ghostty загружает
[настройки из этого каталога](https://ghostty.org/docs/config) после общих файлов из `~/.config`.

## Обновление и откат

Правки связанных файлов доступны после перечитывания конфига приложением.
Для смены набора программ повтори проверку и применение с нужным профилем.
Чтобы отключить весь набор, сначала проверь список удаляемых ссылок.

```sh
dotter --local-config .dotter/macos.toml --dry-run undeploy
dotter --local-config .dotter/macos.toml undeploy
```

Команда `undeploy` работает со всеми записями в текущем кэше Dotter.
Исходники в Git сохраняются. Перед перемещением репозитория сними ссылки
и создай их заново из нового каталога.

## Пакеты на Mac

Для Apple Silicon [flake](../nix/flake.nix) предоставляет VS Code.
Позже можно отдельно перенести в Nix пакеты `fish`, `starship`, `dotter` и
`ghostty-bin`, сохранив профиль Dotter.
