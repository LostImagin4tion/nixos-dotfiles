# Windows на отдельном SSD

В UEFI запись Windows Boot Manager указывает на первый раздел Samsung 990 PRO
(PARTUUID `62ec8a7b-78ad-4d3c-addc-e05362b554f3`). NixOS загружается с
Samsung 9100 PRO. Не копируй каталог Microsoft между дисками.

1. Если Windows использует BitLocker, проверь доступность ключа восстановления.
2. Из корня репозитория запусти `./nix/nix-switch.sh switch`. Пока в
   `nix/modules/windows-esp.nix` указано `null`, в меню будет EDK2 UEFI Shell.
3. Перезагрузи ПК, выбери EDK2 UEFI Shell и выполни `map -c`. Найди
   постоянное имя вида `HD…` для раздела с указанным PARTUUID. Для подробностей
   используй `map -v`. Номер диска Linux и номер Boot0000 для этого не подходят.
4. Подставь найденное имя вместо HD… в команду
   `ls HD…:\EFI\Microsoft\Boot\bootmgfw.efi`. Если файл есть и раздел совпадает,
   выполни `HD…:\EFI\Microsoft\Boot\bootmgfw.efi` и проверь вход в Windows.
5. Вернись в NixOS. В `nix/modules/windows-esp.nix` замени `null` на имя в
   двойных кавычках без двоеточия. Выполни `./nix/nix-switch.sh boot` и
   `sudo bootctl list`. Должен появиться `windows_main.conf`. Отдельный пункт
   Shell исчезнет. Проверь обе ОС и автоматический выбор NixOS через 30 секунд.

Если таймер отличается, проверь `sudo cat /boot/loader/loader.conf`.
При правильном `timeout 30` можно сбросить сохранённую в UEFI поправку
командой `sudo bootctl set-timeout ""`. Для повторного поиска верни `null`
и пересобери загрузочное меню. Windows также доступна напрямую через меню UEFI.
