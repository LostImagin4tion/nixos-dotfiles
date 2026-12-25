# NixOS и nix-darwin

Оба профиля используют [flake.nix](flake.nix) и [flake.lock](flake.lock).
Команды выполняй из корня репозитория. Для повседневной работы см. [сборку и применение](../README.md#сборка-и-применение).

## macOS на Apple Silicon

### Первый запуск

1. Установи [Nix](https://nixos.org/download/#nix-install-macos) и открой новый терминал.
   Если демоном управляет Determinate Nix, выставь `nix.enable = false` в [darwin.nix](darwin.nix).
2. В `programs.mas.user` укажи пользователя macOS, вошедшего в App Store.
   Профиль устанавливает PDFgear через `mas` без Homebrew.
3. Распакуй [Xcode 27.2](https://developer.apple.com/download/all/?q=Xcode%2027.2)
   в `/Applications` или используй уже установленную копию этой версии.
   При смене `darwin.xcode_27_2` повтори импорт с соответствующим Xcode.

```sh
nix-store --add-fixed --recursive sha256 /Applications/Xcode.app
nix --extra-experimental-features 'nix-command flakes' build --no-link ./nix#darwinConfigurations.mac.system
```

Перед активацией сохрани ручные настройки `/etc/pam.d/sudo_local`.
Профиль включает Touch ID для `sudo`. При конфликте файлов в `/etc`
сначала сравни их с предлагаемыми версиями.

```sh
sudo nix --extra-experimental-features 'nix-command flakes' run ./nix#darwin-rebuild -- switch --flake ./nix#mac
sudo xcode-select --switch /Applications/NixApps/Xcode.app/Contents/Developer
xcode-select -p
xcrun --sdk macosx --show-sdk-path
```

Если macOS запрещает обновлять приложения, разреши Ghostty доступ в
«Конфиденциальность и безопасность» → «Управление приложениями».
В новом терминале подключи [Dotter](../.dotter/README.md#macos) и выбери [Fish](../fish/README.md).

### Приложения

Добавляй пакеты в `environment.systemPackages` в [darwin.nix](darwin.nix).
Каталог `/Applications/NixApps` управляется nix-darwin. Храни личные файлы вне него.
Имя без пробела нужно сборкам, которые разбивают путь к SDK Xcode по пробелам.

При переходе со старого имени закрой приложения из этой папки и перед первым
`switch` переименуй её в `NixApps`. Если новый каталог уже существует, сначала
сравни содержимое. После переключения повтори выбор Xcode из раздела выше.

- Telegram для macOS, Zen, Steam и Office берутся из [brew-nix](https://github.com/BatteredBunny/brew-nix).
  На новом Mac активируй Office отдельно. Профиль устанавливает только Word, Excel и PowerPoint.
- В Podman Desktop укажи `/run/current-system/sw/bin/podman` в **Path to Podman Binary**.
  Проверь `podman machine list`. Для `/var/run/docker.sock` нужен отдельный `podman-mac-helper`.
- Bruno и Podman Desktop собраны из исходников без подписи издателя.
  У Spotify и Zoom отключён `fixup` для сохранения подписи.

### AmneziaVPN

Служба запускается из `/Applications/AmneziaVPN.app`. Используй подписанный
установщик из flake. При распаковке приложения в Nix Store теряется часть подписи.
В Fish проверь подпись пакета перед запуском.

```fish
set pkg (nix build --no-link --print-out-paths ./nix#amneziavpn-installer)
pkgutil --check-signature "$pkg"
```

Для установки или обновления выполни `open "$pkg"`. Установщик прерывает
VPN-соединение. Обычный `darwin-switch.sh` его не запускает.

### Разработка

- После смены компилятора или пути к SDK пересоздай кэш CMake. Для OpenMP используй
  `OpenMP::OpenMP_CXX`, для Vulkan — `Vulkan::Vulkan`. При прямом вызове
  `clang++ -fopenmp` укажи пути к заголовкам и библиотеке OpenMP.
- Для X11 добавь `target_include_directories(app PRIVATE ${X11_INCLUDE_DIR})`,
  если цель `X11::X11` не передала оба каталога заголовков.
- Проверь Vulkan командами `vulkaninfo --summary` и `pkg-config --modversion vulkan`.
  Для компиляции шейдеров используй `pkg-config --cflags --libs shaderc`.
  В текущем nixpkgs статическая `shaderc_combined` на этом Mac не линкуется.
  `vkconfig`, `vkcube`, `vkcubepp`, `vkvia`, `spirv-reflect`, `spirv-reflect-pp`
  и `spirv-remap` устанавливаются отдельно с LunarG SDK.
- Пакеты TeX добавляй в `texliveSmall.withPackages`. Путь к личным стилям
  покажет `kpsewhich -var-value=TEXMFHOME`.

## NixOS

[configuration.nix](configuration.nix) подключает [модули](modules/) рабочей станции.
Команда `./nix/nix-switch.sh test` применяет изменения до перезагрузки,
`./nix/nix-switch.sh boot` готовит их к следующей загрузке.
После входа подключи [Dotter](../.dotter/README.md#nixos) и проверь [Hyprland](../hypr/README.md).

### JupyterHub

[Hub](http://127.0.0.1:28473) слушает только локальный адрес.
Для доступа с Mac оставь SSH-туннель открытым и войди в Hub с логином и паролем NixOS.

```sh
ssh -N -i ~/.ssh/nixos-home-pc -o IdentitiesOnly=yes -o ExitOnForwardFailure=yes \
  -L 127.0.0.1:28473:127.0.0.1:28473 lostimagination@192.168.1.34
```

Ключи владельца заданы в [users.nix](modules/users.nix). Для гостя подставь его
логин и путь к ключу. [Гостевой доступ](modules/jupyterhub.nix) по SSH ограничен
туннелем из `192.168.1.0/24` к Hub. В JupyterLab гость может выполнять код на рабочей станции.

- Для выдачи доступа добавь имя пользователя и список публичных ключей в
  [`workstation.jupyterGuests`](configuration.nix), примени профиль и задай пароль через `sudo passwd имя`.
- Для отзыва останови сервер и сеансы гостя, заблокируй пароль, удали запись
  и примени профиль. Проверь оставшиеся учётные записи и ключи SSH.

### Ядро Python с CUDA

В терминале JupyterLab создай окружение и зарегистрируй ядро.

```sh
uv init --bare --vcs none --python 3.12 ~/notebooks/example
cd ~/notebooks/example
uv add --dev ipykernel
uv add numpy torch
uv run python -m ipykernel install --user --name example --display-name "Python 3.12 (example)"
```

В выбранном ядре проверь `torch.cuda.is_available()` после `import torch`.
Для восстановления окружения используй `uv sync --locked`.
После переноса проекта повтори регистрацию ядра.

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
