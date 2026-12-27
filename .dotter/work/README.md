# Домашние настройки рабочего Mac

После [активации системы](../../nix/darwin/work/README.md) открой новый Fish.
Если подключён приватный профиль, запусти
его скрипт развёртывания. Для базового профиля запускай [Dotter](deploy.sh)
из корня репозитория от обычного пользователя.

```sh
./.dotter/work/deploy.sh --dry-run
./.dotter/work/deploy.sh
```

У рабочего профиля свои [пути](global.toml) и кэш. Перед первым запуском сохрани
занимающие эти пути файлы. При конфликте проверь уже созданные ссылки.

## Терминал

[Fish](../../fish/work/dotfiles-work.fish) загружается через `conf.d`.
[Starship](../../starship/work/starship.toml) и [Ghostty](../../ghostty/work/config.ghostty)
используют тему Catppuccin Mocha. Для смены оболочки входа выполни в терминале

```sh
grep -Fx /run/current-system/sw/bin/fish /etc/shells && chsh -s /run/current-system/sw/bin/fish
```

## VS Code

Dotter связывает только [клавиши](../../vscode/work/keybindings.json).
После успешного запуска без аргументов [скрипт](deploy.sh) устанавливает
недостающие [расширения](../../vscode/work/extensions.txt). Если в
`~/Library/Application Support/Code/User/` ещё нет `settings.json`, скрипт
копирует [стартовые настройки](../../vscode/work/settings.json).

Настройки и сниппеты редактируй в VS Code. Они остаются локальными.
Изменения стартового файла на существующий профиль не влияют.
В стартовых настройках отключён Workspace Trust. Открывай только доверенные проекты.

## Откат

Проверь список через `./.dotter/work/deploy.sh --dry-run undeploy`.
Команда `./.dotter/work/deploy.sh undeploy` снимает все ссылки из рабочего кэша.
Локальные настройки и установленные расширения сохраняются.
