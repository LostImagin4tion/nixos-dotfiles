# Ghostty

Ghostty — терминал для Linux и macOS с вкладками и разделением окна на панели.
[Общий конфиг](.config/ghostty/config.ghostty) задаёт тему Catppuccin Mocha,
размер шрифта 14 и отступы. Используется встроенный шрифт Ghostty.

На NixOS Ghostty установлен как [системный пакет](../nix/modules/system-packages.nix).
Конфиг подключается через [Dotter](../.dotter/README.md).
В [Hyprland](../hypr/README.md) терминал открывается по Super + T.

На Mac [nix-darwin](../nix/darwin.nix) устанавливает `ghostty-bin`.
[Профиль Dotter](../.dotter/README.md) подключает тот же файл
в `~/.config/ghostty/config.ghostty`. Терминал автоматически распознаёт
[Fish](https://ghostty.org/docs/features/shell-integration), когда он выбран оболочкой.
