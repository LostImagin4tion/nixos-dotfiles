# Личный Mac на Apple Silicon

Команды выполняй из корня репозитория. [Сборка и применение](../../../README.md#сборка-и-применение) · [Обновление и откат](../../README.md#обновление-и-откат)

## Первый запуск

1. Установи [Nix](https://nixos.org/download/#nix-install-macos) и открой новый терминал.
   Если демоном управляет Determinate Nix, добавь `nix.enable = false` в [default.nix](default.nix).
2. Укажи пользователя macOS, вошедшего в App Store, в `programs.mas.user`
   в файле [applications.nix](applications.nix).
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
В новом терминале подключи [Dotter](../../../.dotter/README.md) и выбери [Fish](../../../fish/README.md).

## Приложения

Программы личного Mac лежат в [applications.nix](applications.nix), инструменты —
в [development.nix](development.nix), общие для обоих Mac — в [modules/darwin](../../modules/darwin/).
Приложения без обёрток CLI добавляй в `workstation.macApps`.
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

## AmneziaVPN

Служба запускается из `/Applications/AmneziaVPN.app`. Используй подписанный
установщик из flake. При распаковке приложения в Nix Store теряется часть подписи.
В Fish проверь подпись пакета перед запуском.

```fish
set pkg (nix build --no-link --print-out-paths ./nix#amneziavpn-installer)
pkgutil --check-signature "$pkg"
```

Для установки или обновления выполни `open "$pkg"`. Установщик прерывает
VPN-соединение. Обычный `./nix/switch.sh mac` его не запускает.

## Разработка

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
