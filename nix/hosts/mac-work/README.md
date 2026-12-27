# Рабочий Mac на Apple Silicon

[Профиль mac-work](default.nix) содержит только отличия этой машины. Общая часть
двух Mac лежит в [modules/darwin](../../modules/darwin/). При наличии приватного
flake собирай и применяй его. Он расширяет выход `darwinConfigurations.mac-work`,
задаёт пользователя для служб и добавляет внутренние инструменты.

## Сборка и применение

Из корня репозитория можно собрать базовый профиль и сравнить результат
с активным поколением. Для расширенного профиля сравнивай результат его сборки.

```sh
./nix/switch.sh mac-work build --print-out-paths
readlink /run/current-system
```

На новом Mac установи [Nix](https://nixos.org/download/#nix-install-macos).
Если демоном управляет Determinate Nix, задай `nix.enable = false`
в модуле машины. Для первой активации базового профиля выполни

```sh
sudo nix --extra-experimental-features 'nix-command flakes' run ./nix#darwin-rebuild -- switch --flake ./nix#mac-work
```

Для последующих активаций базового профиля используй `./nix/switch.sh mac-work`.
[Домашние настройки](../../../.dotter/README.md) применяются отдельно.
См. [обновление и откат](../../README.md#обновление-и-откат).

## Приложения и разработка

- [Общие](../../modules/darwin/applications.nix) и [рабочие](applications.nix) приложения
  устанавливаются в `/Applications/NixApps`.
  Команды `betterdisplay`, `bruno`, `code`, `dbeaver-community`, `ghostty`,
  `google-chrome`, `obs`, `podman-desktop` и `studio` запускают те же копии, что и Dock.
  Каталог синхронизируется при активации. Храни данные и плагины вне него.
- Если задан `system.primaryUser`, при активации `mas` устанавливает PDFgear
  через App Store. Сначала войди в App Store под этим пользователем.
- [Инструменты разработки](development.nix) используют JDK 21. Для IDE укажи
  `/run/current-system/sw/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home`.
  Xcode, Android SDK, NDK и версии Ruby устанавливаются отдельно.
  Для сборки Ruby в Fish держи Homebrew вне `PATH`. Иначе `ruby-build` выберет
  его библиотеки даже при наличии `libyaml` и `readline` в Nix.
- В профиле установлены Python 3.14 с `pip` и `wheel`, а также `uv`.

После обновления открой новый Fish и проверь нужные инструменты.

```fish
type -a code java adb rbenv python3
codesign --verify --deep --strict /run/current-system/sw/Library/Java/JavaVirtualMachines/zulu-21.jdk
"$JAVA_HOME/bin/java" -version
pkg-config --modversion openssl libavcodec
```
