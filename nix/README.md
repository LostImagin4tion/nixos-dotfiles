# NixOS

NixOS собирает систему из конфигурации, которую можно хранить в Git.
Здесь описано, как загрузить рабочую станцию, какие драйверы и программы
установить и какие службы запустить. Если обновление не подошло, в меню
загрузки можно выбрать предыдущее поколение системы.

[flake.nix](flake.nix) задаёт сборку `nixos-lostimagination`, а
[flake.lock](flake.lock) фиксирует версию nixpkgs. В [configuration.nix](configuration.nix)
подключаются [модули](modules/) для загрузчика, NVIDIA, Fish, JupyterHub и других
компонентов.

Из этого каталога запусти `./nix-switch.sh build --no-link` для сборки
или `./nix-switch.sh switch` для применения. Подробнее о
[сборке и откате](../README.md#сборка-и-обновления).

На новой машине задай автора коммитов в своей учётной записи.
Подставь свои имя и адрес в команды ниже.

```sh
git config --global user.name "Имя Фамилия"
git config --global user.email "name@example.org"
```

На Mac с Apple Silicon этот же flake предоставляет [VS Code](../vscode/README.md)
как отдельный пакет `packages.aarch64-darwin.vscode`.
