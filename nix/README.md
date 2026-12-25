# NixOS и nix-darwin

Оба профиля используют [flake.nix](flake.nix) и [flake.lock](flake.lock).
Команды выполняй из корня репозитория. Для повседневной работы см. [сборку и применение](../README.md#сборка-и-применение).

- [macOS на Apple Silicon](darwin/README.md) · `mac`
- [NixOS](nixos/README.md) · `nixos-lostimagination`

## Обновление и откат

Обновляй нужный вход отдельно, затем проверь изменения и пересобери профиль.

```sh
nix flake update --flake ./nix nixpkgs
git diff -- nix/flake.lock
nix flake check ./nix --all-systems --no-build
```

Для каталога приложений замени `nixpkgs` на `brew-api`, для установщика Spotify —
на `spotify-dmg`. Метка `latest` у Spotify не обновляет файл в `flake.lock`.

| Система | Вернуться к предыдущему поколению |
| --- | --- |
| macOS | `sudo darwin-rebuild --rollback` |
| NixOS | `sudo nixos-rebuild switch --rollback` или выбор поколения в systemd-boot |

Откат системы не меняет домашний каталог. [Ссылки Dotter](../.dotter/README.md#откат) снимаются отдельно.
