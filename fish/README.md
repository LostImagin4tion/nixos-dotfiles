# Fish

На Mac [Dotter](../.dotter/macos.toml) подключает [dotfiles-macos.fish](.config/fish/conf.d/dotfiles-macos.fish)
через `conf.d`. Личный `~/.config/fish/config.fish` остаётся на месте.
Проверь, что `starship init fish` и `plugin-git` не подключены дважды.

После активации nix-darwin проверь Fish и смени оболочку входа.

```sh
grep -Fx /run/current-system/sw/bin/fish /etc/shells && chsh -s /run/current-system/sw/bin/fish
```

Открой новый сеанс. Перед удалением Fish верни системную оболочку командой
`chsh -s /bin/zsh`. На NixOS Fish настраивается в [programs.nix](../nix/nixos/modules/programs.nix).
