# Терминалы на macOS

[Dotter](https://github.com/SuperCuber/dotter/wiki/1.-Getting-Started) связывает файлы
в домашнем каталоге с их исходниками в этом репозитории. В [global.toml](global.toml)
заданы пути, а в [macos.toml](macos.toml) выбраны Kitty, Ghostty, Fish и Starship.
Профиль создаёт пять ссылок. Две из них нужны Kitty для конфига и темы.
Личный `~/.config/fish/config.fish` остаётся на месте.

## Первый запуск

На Mac из корня репозитория установи недостающие программы через
[Homebrew](https://brew.sh/). Оставь в командах только нужные пакеты.

```sh
brew install dotter fish starship
brew install --cask ghostty kitty font-jetbrains-mono-nerd-font
```

Если нужен только один терминал, установи его и убери второй из **локальной копии**
профиля. Для этого скопируй `.dotter/macos.toml` в `.dotter/local.toml` и в командах
ниже замени `.dotter/macos.toml` на `.dotter/local.toml`. Git игнорирует локальный
файл. Для Ghostty достаточно `packages = ["ghostty", "fish", "starship"]`.
Шрифт для Kitty в этом случае можно пропустить.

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
в прежнюю оболочку. Оба терминала используют оболочку учётной записи.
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

## Переход на Nix в будущем

Менеджер пакетов можно менять отдельно от Dotter. Для Apple Silicon в закреплённом
nixpkgs доступны `fish`, `starship`, `dotter`, `kitty` и `ghostty-bin`.
На Intel Mac этот выпуск nixpkgs 26.11 не поддерживает `x86_64-darwin`.
Текущий [flake](../nix/flake.nix) описывает только рабочую станцию NixOS.
