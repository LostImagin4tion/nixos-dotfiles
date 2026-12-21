# NixOS и nix-darwin

[Flake](flake.nix) описывает рабочую станцию NixOS и Mac с Apple Silicon.
Оба профиля используют одну ревизию nixpkgs из [flake.lock](flake.lock).

## NixOS

NixOS собирает систему из конфигурации, которую можно хранить в Git.
Здесь описано, как загрузить рабочую станцию, какие драйверы и программы
установить и какие службы запустить. Если обновление не подошло, в меню
загрузки можно выбрать предыдущее поколение системы.

Для `nixos-lostimagination` в [configuration.nix](configuration.nix)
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

## macOS на Apple Silicon

[nix-darwin](https://github.com/nix-darwin/nix-darwin) управляет
системными пакетами Mac. [darwin.nix](darwin.nix) устанавливает Git, Dotter,
Fish с Git-сокращениями, Starship, Ghostty и VS Code. Имя профиля `mac`
выбирается явно и не меняет имя компьютера или пользователя.

### Первый запуск

1. Установи [Nix](https://nixos.org/download/#nix-install-macos) и открой новое
   окно терминала. Для стандартного Nix оставь `nix.enable = true`. Если уже
   установлен Determinate Nix со своим демоном, поставь `nix.enable = false`
   в [darwin.nix](darwin.nix) до проверки.
2. Сохрани локальные настройки. Если приложения уже установлены через Homebrew
   или `nix profile`, проверь `type -a code fish starship dotter`. Старые копии
   можно убрать после проверки новых. Каталог `/Applications/Nix Apps` управляется
   nix-darwin, свои файлы храни вне него.
3. Из **корня репозитория** проверь сборку и совместимость системных файлов.

```sh
nix --extra-experimental-features 'nix-command flakes' build --no-link ./nix#darwinConfigurations.mac.system
sudo nix --extra-experimental-features 'nix-command flakes' run ./nix#darwin-rebuild -- check --flake ./nix#mac
```

Если проверка сообщила о конфликте в `/etc`, сравни указанные файлы и сохрани
свои изменения перед активацией. После успешной проверки примени сборку.

```sh
sudo nix --extra-experimental-features 'nix-command flakes' run ./nix#darwin-rebuild -- switch --flake ./nix#mac
```

Открой новый терминал и подключи [профиль Dotter](../.dotter/README.md#первый-запуск-на-mac).
Там же описано, как сделать Fish основной оболочкой. Сама активация
сохраняет текущую оболочку учётной записи.

### Управление пакетами

Добавляй пакеты в `environment.systemPackages` в [darwin.nix](darwin.nix).
Для приложения с несвободной лицензией проверь список разрешений
`allowUnfreePredicate`. Сейчас разрешён VS Code.

```sh
nix build --no-link ./nix#darwinConfigurations.mac.system
sudo darwin-rebuild switch --flake ./nix#mac
```

Предыдущую системную сборку можно вернуть через `sudo darwin-rebuild --rollback`.
Ссылки Dotter управляются [отдельно](../.dotter/README.md#обновление-и-откат).
Перед удалением Fish из системы верни другую оболочку входа, например
`chsh -s /bin/zsh`.
