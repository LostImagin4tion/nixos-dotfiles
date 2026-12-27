# Hyprland

В SDDM выбери **Hyprland (uwsm-managed)**. [Основной конфиг](hyprland.lua)
подключает [оформление](modules/appearance.lua) и [горячие клавиши](modules/bindings.lua).
Пакеты и службы сеанса описаны в [hyprland.nix](../nix/modules/nixos/hyprland.nix).

## Клавиатура

В таблице указаны физические клавиши. [keyd](../nix/modules/nixos/keyboard.nix)
меняет их во всех сеансах Linux. Alt у пробела работает как Ctrl, Win — как Alt,
удержание Caps Lock — как Super. Короткое нажатие Caps Lock меняет регистр.

| Клавиши | Действие |
| --- | --- |
| Alt + C / V | Копировать / вставить. Ctrl + C в терминале прерывает команду |
| Alt + ← / → или ↑ / ↓ | Начало / конец строки или документа |
| Win + ← / → или Backspace / Delete | Переместиться на слово или удалить его |
| Alt + Space или Win + Shift | Сменить US/RU |
| Alt + Tab, с Shift в обратную сторону | Переключить окно |
| Win + Space или Caps Lock + Space | Открыть Rofi |
| Caps Lock + T / E | Открыть Ghostty / Dolphin |
| Caps Lock + стрелки | Переместить фокус |
| Caps Lock + 1…0 / S | Выбрать стол 1…10 / переключить дополнительный. С Shift перенести туда окно |
| Caps Lock + V / P / J | Плавающее окно / псевдотайлинг / смена направления деления |
| Ctrl + F9 / F10 / F11 | Снимок экрана / окна / области |
| Ctrl + Shift + Q | Заблокировать экран |
| Caps Lock + C / M | Закрыть окно / завершить сеанс |

В KDE назначь смену раскладки на Alt + Shift. Для временного отключения
переназначений выполни `sudo systemctl stop keyd`, для возврата — `sudo systemctl start keyd`.

## Проверка сеанса

```sh
Hyprland --verify-config -c "$HOME/.config/hypr/hyprland.lua"
hyprctl configerrors
hyprctl monitors all
systemctl --user status waybar swaync hyprpaper hypridle
```

[Таймеры простоя](hypridle.conf) · [Экран блокировки](hyprlock.conf) · [Обои](hyprpaper.conf)
