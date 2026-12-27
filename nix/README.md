# NixOS и nix-darwin

[flake.nix](flake.nix) собирает каждую машину из общих модулей и её собственного каталога.
Команды выполняй из корня репозитория. Для повседневной работы см. [сборку и применение](../README.md#сборка-и-применение).

| Каталог | Что внутри |
| --- | --- |
| [modules/common.nix](modules/common.nix) | Настройки всех трёх машин |
| [modules/darwin](modules/darwin/) | Общая часть двух Mac |
| [modules/nixos](modules/nixos/) | Рабочий стол, службы и пользователи NixOS |
| [hosts/mac](hosts/mac/README.md) | Отличия личного Mac |
| [hosts/mac-work](hosts/mac-work/README.md) | Отличия рабочего Mac |
| [hosts/nixos](hosts/nixos/README.md) | Железо, загрузка и гости рабочей станции |

Если настройка нужна обоим Mac, правь `modules/darwin`. Если одному, правь его
каталог в `hosts`. Файлы называются одинаково: `applications.nix` для приложений,
`development.nix` для инструментов разработки.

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

Откат системы не меняет домашние файлы. Ссылки Dotter снимай
по [отдельной инструкции](../.dotter/README.md#откат).
