# Fish

Fish — командная оболочка с интерактивными подсказками и автодополнением.
На Mac [профиль Dotter](../.dotter/README.md) добавляет в `conf.d`
[файл запуска](.config/fish/conf.d/dotfiles-macos.fish). Он находит Homebrew
на Apple Silicon и Intel, если его ещё нет в `PATH`, и подключает
[Starship](../starship/README.md) в интерактивных сеансах.

[nix-darwin](../nix/darwin.nix) устанавливает Fish и `plugin-git`, подключает
Git-сокращения и добавляет Fish в список разрешённых оболочек. На NixOS
Starship и Git-сокращения подключает [системный модуль](../nix/modules/programs.nix).

Если в личном `config.fish` уже есть `starship init fish`, оставь инициализацию
только в одном месте. При переходе с Fisher проверь, не подключён ли
`plugin-git` дважды.
