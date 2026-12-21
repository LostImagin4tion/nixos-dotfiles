# Starship

Starship формирует приглашение командной строки в Fish. Перед вводом команды
видно, под каким пользователем ты работаешь, в каком каталоге находишься
и какая ветка Git выбрана в репозитории.

В [starship.toml](.config/starship.toml) заданы порядок элементов, разделители,
цвета Catppuccin Mocha и отображение контекста Docker. Интеграция с Fish
включена в [настройках программ NixOS](../nix/modules/programs.nix).
На Mac [профиль Dotter](../.dotter/README.md) подключает этот же файл,
а [Fish](../fish/README.md) запускает Starship при открытии терминала.
