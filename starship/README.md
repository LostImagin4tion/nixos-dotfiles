# Starship

[starship.toml](.config/starship.toml) общий для личного Mac и NixOS. Для изменения состава
приглашения правь `format`, для цветов — `palettes.catppuccin_mocha`.
Инициализация Fish находится в [конфиге macOS](../fish/.config/fish/conf.d/dotfiles-macos.fish)
и [модуле NixOS](../nix/nixos/modules/programs.nix).

На рабочем Mac [Starship](work/starship.toml) показывает ветки Git и Arc
в одном стиле. Модуль `custom.arc_branch` определяет точку монтирования
через `df` и читает ветку из `.arc/HEAD`. Вне Arc этот блок скрыт.
Изменения вступают в силу при следующей отрисовке приглашения.
