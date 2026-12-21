# Ghostty

Ghostty — терминал для Linux и macOS с вкладками и разделением окна на панели.
[Общий конфиг](.config/ghostty/config.ghostty) задаёт тему Catppuccin Mocha,
размер шрифта 14 и отступы. Используется встроенный шрифт Ghostty.

На NixOS Ghostty установлен как [системный пакет](../nix/modules/system-packages.nix).
Конфиг подключается через [Dotter](../.dotter/README.md).
В [Hyprland](../hypr/README.md) терминал открывается по Caps Lock + T.
Файл [linux.ghostty](linux.ghostty) подключается только профилем NixOS.
Он направляет Shift + Insert от [Alt + V](../README.md#клавиатура-в-linux)
в системный буфер обмена. Для копирования выдели текст и нажми Alt + C.

На Mac [nix-darwin](../nix/darwin.nix) устанавливает `ghostty-bin`.
[Профиль Dotter](../.dotter/README.md) подключает тот же файл
в `~/.config/ghostty/config.ghostty`. Терминал автоматически распознаёт
[Fish](https://ghostty.org/docs/features/shell-integration), когда он выбран оболочкой.
