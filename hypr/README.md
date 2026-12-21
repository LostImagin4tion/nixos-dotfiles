# Hyprland

Hyprland раскладывает окна по экрану и позволяет управлять ими с клавиатуры.
Для этого профиля в SDDM выбери **Hyprland (uwsm-managed)**. KDE остаётся
отдельным сеансом.

[Профиль NixOS](../.dotter/nixos.toml) подключает [hyprland.lua](.config/hypr/hyprland.lua),
[оформление](.config/hypr/modules/appearance.lua) и [сочетания клавиш](.config/hypr/modules/bindings.lua).
Для MSI MPG 274U E16M задано 3840×2160 при 120 Гц и масштаб 5/3.
Остальные мониторы используют предпочтительный режим и автоматический масштаб.

| Клавиши | Действие |
| --- | --- |
| Super + T, E, Space | Открыть Ghostty, Dolphin или Rofi |
| Alt + Shift | Сменить раскладку US/RU |
| Super + стрелки | Переместить фокус |
| Super + 1…0 | Перейти на рабочий стол 1…10. С Shift — перенести окно |
| Super + S | Показать или скрыть дополнительный стол. С Shift — перенести туда окно |
| Super + V, P, J | Переключить плавающий режим, псевдотайлинг или направление деления |
| Ctrl + F9, F10, F11 | Снимок экрана, окна или области |
| Ctrl + Shift + Q | Заблокировать экран |
| Super + C, M | Закрыть окно или завершить сеанс UWSM |

Для проверки синтаксиса выполни `Hyprland --verify-config -c "$HOME/.config/hypr/hyprland.lua"`.
Внутри сеанса проверь активный режим через `hyprctl monitors all`,
а ошибки конфигурации через `hyprctl configerrors`.
