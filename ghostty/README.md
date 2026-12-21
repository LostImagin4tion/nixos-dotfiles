# Ghostty

Ghostty — терминал для Linux и macOS с вкладками и разделением окна на панели.
[Общий конфиг](.config/ghostty/config.ghostty) задаёт тему Catppuccin Mocha,
размер шрифта 14 и отступы. Используется встроенный шрифт Ghostty.

На NixOS можно открыть отдельное окно из корня репозитория без изменения
настроек Kitty или пересборки системы.

```sh
nix run ./nix#nixosConfigurations.nixos-lostimagination.pkgs.ghostty -- --config-file="$PWD/ghostty/.config/ghostty/config.ghostty"
```

На Mac [профиль Dotter](../.dotter/README.md) подключает тот же файл
в `~/.config/ghostty/config.ghostty`. Терминал автоматически распознаёт
[Fish](https://ghostty.org/docs/features/shell-integration), когда он выбран оболочкой.
