# Hyprland

Hyprland раскладывает окна по экрану и позволяет управлять ими с клавиатуры.
Для этого профиля в SDDM выбери **Hyprland (uwsm-managed)**. KDE остаётся
отдельным сеансом.

[Профиль NixOS](../.dotter/nixos.toml) подключает [hyprland.lua](.config/hypr/hyprland.lua),
[оформление](.config/hypr/modules/appearance.lua) и [сочетания клавиш](.config/hypr/modules/bindings.lua).
Для MSI MPG 274U E16M задано 3840×2160 при 120 Гц и масштаб 5/3.
Остальные мониторы используют предпочтительный режим и автоматический масштаб.

Указаны физические клавиши с [переназначениями keyd](../README.md#клавиатура-в-linux).
В Lua имена `SUPER` и `ALT` обозначают логические модификаторы.

| Клавиши | Действие |
| --- | --- |
| Caps Lock + T, E, Space | Открыть Ghostty, Dolphin или Rofi |
| Alt + Space или Win + Shift | Сменить раскладку US/RU |
| Alt + Tab | Следующее окно на рабочем столе. С Shift — предыдущее |
| Win + Space | Открыть Rofi |
| Caps Lock + стрелки | Переместить фокус |
| Caps Lock + 1…0 | Перейти на рабочий стол 1…10. С Shift — перенести окно |
| Caps Lock + S | Показать или скрыть дополнительный стол. С Shift — перенести туда окно |
| Caps Lock + V, P, J | Переключить плавающий режим, псевдотайлинг или направление деления |
| Ctrl + F9, F10, F11 | Снимок экрана, окна или области |
| Ctrl + Shift + Q | Заблокировать экран |
| Caps Lock + C, M | Закрыть окно или завершить сеанс UWSM |

Для проверки синтаксиса выполни `Hyprland --verify-config -c "$HOME/.config/hypr/hyprland.lua"`.
Внутри сеанса проверь активный режим через `hyprctl monitors all`,
а ошибки конфигурации через `hyprctl configerrors`.

## Службы сеанса

[systemd](../nix/modules/services.nix) запускает Waybar, SwayNC, Hyprpaper и
Hypridle при входе через UWSM. Для проверки выполни
`systemctl --user status waybar swaync hyprpaper hypridle`.

[Hypridle](.config/hypr/hypridle.conf) блокирует сеанс через 10 минут,
выключает монитор через 13 минут 20 секунд и переводит компьютер в сон
через 30 минут простоя. [Hyprlock](.config/hypr/hyprlock.conf) показывает
текущую раскладку. Он использует те же [обои](.config/hypr/backgrounds/main.png),
что и [Hyprpaper](.config/hypr/hyprpaper.conf).
