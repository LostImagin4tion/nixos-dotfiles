# Fish

Fish — командная оболочка с интерактивными подсказками и автодополнением.
На Mac [профиль Dotter](../.dotter/README.md) добавляет в `conf.d`
[файл запуска](.config/fish/conf.d/dotfiles-macos.fish). Он находит Homebrew
на Apple Silicon и Intel, если его ещё нет в `PATH`, и подключает
[Starship](../starship/README.md) в интерактивных сеансах.

Если в личном `config.fish` уже есть `starship init fish`, оставь инициализацию
только в одном месте. На NixOS Starship и Git-сокращения подключает
[системный модуль](../nix/modules/programs.nix).

Для тех же Git-сокращений на Mac можно установить
[Fisher](https://formulae.brew.sh/formula/fisher) и [plugin-git](https://github.com/jhillyerd/plugin-git)
из Fish.

```fish
brew install fisher
fisher install jhillyerd/plugin-git@v0.4
```
