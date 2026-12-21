# Hyprland

Hyprland управляет окнами и рабочими столами в сеансе Wayland. Он сам
раскладывает окна по экрану, а с клавиатуры можно менять фокус, перемещать
окна и переключаться между рабочими столами.

На NixOS [hyprland.lua](.config/hypr/hyprland.lua) загружает штатную конфигурацию
Hyprland 0.57.2 и переносит запуск терминала на Super + T. Сочетание открывает
[Ghostty](../ghostty/README.md). Чтобы подключить только этот файл на новой машине,
выполни команды из корня репозитория.

```sh
mkdir -p ~/.config/hypr
ln -srT hypr/.config/hypr/hyprland.lua ~/.config/hypr/hyprland.lua
Hyprland --verify-config
```

Прежний [hyprland.conf](.config/hypr/hyprland.conf) и его [модули](.config/hypr/modules/)
хранят настройки мониторов, оформления, ввода и запуска [Rofi](../rofi/README.md).
Их перенос на Lua остаётся отдельной задачей из [аудита](../nix/AUDIT.md).
