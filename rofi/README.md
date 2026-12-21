# Rofi

Rofi позволяет запустить программу по нескольким буквам её названия.
Команда `rofi -show drun` открывает поиск по установленным приложениям.
В [модуле Hyprland](../hypr/.config/hypr/modules/bindings.lua)
она назначена на Alt + Space и Caps Lock + Space при включённом keyd.

[config.rasi](.config/rofi/config.rasi) задаёт расположение строки поиска
и списка результатов. В меню можно переключаться между поиском приложений,
просмотром файлов, выбором окна и запуском команд. Цвета вынесены в
[тему Catppuccin Mocha](.config/rofi/themes/Catppuccin-Mocha.rasi).
