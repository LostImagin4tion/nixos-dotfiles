# Waybar

Waybar показывает состояние рабочего стола и компьютера на верхней панели
в Hyprland. Слева видны рабочие столы и загрузка системы, в центре — часы
и погода, справа — сеть, звук, раскладка клавиатуры и меню питания.

[config.jsonc](.config/waybar/config.jsonc) определяет состав панели и действия
по нажатию, а [style.css](.config/waybar/style.css) задаёт её оформление.
Данные о погоде получает [скрипт на Python](.config/waybar/scripts/waybar-weather.py).
Кнопка питания открывает [Wlogout](../wlogout/README.md).
