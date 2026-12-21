# Kitty

Kitty открывает окно терминала, в котором можно запускать команды,
собирать NixOS и работать с Git. В конфигурации Hyprland терминал
вызывается сочетанием Super + T.

[kitty.conf](.config/kitty/kitty.conf) задаёт шрифт и его размер,
а [current-theme.conf](.config/kitty/current-theme.conf) содержит цвета
Catppuccin Mocha. На Mac оба файла подключает [профиль Dotter](../.dotter/README.md).
Оболочка Fish выбрана в [настройках пользователя NixOS](../nix/modules/users.nix).
За вид строки ввода отвечает [Starship](../starship/README.md).
