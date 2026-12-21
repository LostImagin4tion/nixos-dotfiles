# Rofi

Rofi позволяет запустить программу по нескольким буквам её названия.
Команда `rofi -show drun` открывает поиск по установленным приложениям.
В прежнем [модуле Hyprland](../hypr/.config/hypr/modules/keybindings.conf)
она назначена на Super + Space.

[config.rasi](.config/rofi/config.rasi) задаёт расположение строки поиска
и списка результатов. В меню можно переключаться между поиском приложений,
просмотром файлов, выбором окна и запуском команд. Цвета вынесены в
[тему Catppuccin Mocha](.config/rofi/themes/Catppuccin-Mocha.rasi).
