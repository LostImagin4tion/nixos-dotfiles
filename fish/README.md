# Fish

На обоих Mac [Dotter](../.dotter/README.md) подключает файлы через `conf.d`.

| Файл | Где используется |
| --- | --- |
| [common.fish](common.fish) | Оба Mac. Переменные, редактор, Starship |
| [mac.fish](mac.fish) | Личный Mac. Пути Go и Cargo |
| [mac-work.fish](mac-work.fish) | Рабочий Mac. Пути Android и JetBrains, rbenv, локаль |

`common.fish` загружается первым, потому что `conf.d` читается по алфавиту.
Личный `~/.config/fish/config.fish` остаётся на месте. Проверь, что
`starship init fish` и `plugin-git` не подключены дважды.

После активации nix-darwin проверь Fish и смени оболочку входа.

```sh
grep -Fx /run/current-system/sw/bin/fish /etc/shells && chsh -s /run/current-system/sw/bin/fish
```

Открой новый сеанс. Перед удалением Fish верни системную оболочку командой
`chsh -s /bin/zsh`. На NixOS Fish настраивается в [programs.nix](../nix/nixos/modules/programs.nix).
