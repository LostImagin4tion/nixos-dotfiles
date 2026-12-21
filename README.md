# Конфиги для NixOS и macOS

На NixOS 26.11 здесь описана рабочая станция `nixos-lostimagination`.
На Mac с Apple Silicon [nix-darwin](nix/README.md#macos-на-apple-silicon)
устанавливает программы, а [Dotter](.dotter/README.md) подключает их настройки.
Команды ниже выполняются из корня репозитория.

## Что где лежит

| Каталог | Назначение |
| --- | --- |
| [nix](nix/README.md) | Сборка NixOS и macOS, загрузчик, драйверы, Fish и JupyterHub |
| [.dotter](.dotter/README.md) | Профили Dotter для NixOS и macOS |
| [vscode](vscode/README.md) | Настройки, горячие клавиши, сниппеты и расширения VS Code |
| [fish](fish/README.md) | Подключение Starship к интерактивной оболочке Fish на Mac |
| [ghostty](ghostty/README.md) | Терминал Ghostty с темой Catppuccin Mocha для обеих ОС |
| [hypr](hypr/README.md) | Управление окнами, рабочими столами и горячими клавишами в Hyprland |
| [starship](starship/README.md) | Приглашение командной строки с текущим каталогом и веткой Git |
| [rofi](rofi/README.md) | Поиск и запуск приложений с клавиатуры |
| [waybar](waybar/README.md) | Верхняя панель с рабочими столами, часами и состоянием системы |
| [wlogout](wlogout/README.md) | Меню блокировки, выхода и выключения компьютера |
| [wofi](wofi/README.md) | Оформление альтернативного меню запуска Wofi |

## Оформление конфигов

- Если в массиве или списке больше трёх элементов, пиши каждый с новой строки.
- Длинные лямбды и объекты разбивай на несколько строк. Каждое поле пиши
  с новой строки. В TOML для этого используй отдельные таблицы.

## Сборка и обновления

На NixOS скрипт `nix-switch.sh` находит [flake](nix/flake.nix) рядом с собой.
Новые модули нужно добавить в Git перед сборкой, иначе Nix их не увидит.

```sh
./nix/nix-switch.sh build --no-link
./nix/nix-switch.sh test
./nix/nix-switch.sh switch
```

`test` временно активирует систему. `switch` также обновляет меню загрузки,
`boot` готовит изменения только для следующего старта. Для отката выбери
предыдущее поколение в systemd-boot или выполни `sudo nixos-rebuild switch --rollback`.
Откат поколения не откатывает файлы в домашнем каталоге.

- Для осознанного обновления пакетов в пределах 26.11 выполни
  `nix flake update --flake ./nix nixpkgs`, проверь изменения в [nix/flake.lock](nix/flake.lock)
  и повтори сборку.
- [Аудит конфигов](nix/AUDIT.md) описывает состояние рабочего стола и системных настроек.

## Профиль NixOS

После первой активации войди в новую сессию. Ghostty использует оболочку
учётной записи. NixOS подключает Starship и Git-сокращения Fish.
В [Hyprland](hypr/README.md) удерживай Caps Lock и нажми T, чтобы открыть Ghostty.

[Dotter](.dotter/README.md) подключает Ghostty, Starship, VS Code
и рабочий стол Hyprland с Waybar, Rofi и Wlogout.
Перед первым применением сохрани свои [настройки VS Code](vscode/README.md).
Если проверка обнаружит конфликт, сравни файлы и сохрани локальные изменения
до создания ссылок.

```sh
dotter -l .dotter/nixos.toml --dry-run
dotter -l .dotter/nixos.toml
```

### Клавиатура в Linux

[Модуль keyd](nix/modules/keyboard.nix) переназначает обе пары Alt и Win
на всех клавиатурах Linux. Раскладки US/RU и расположение знаков сохранены.
В таблице указаны физические клавиши.

| Клавиша | Назначение |
| --- | --- |
| Alt у пробела | ⌘ Command. Для обычных сочетаний отправляет Ctrl |
| Win | ⌥ Option. Для обычных сочетаний отправляет Alt |
| Ctrl | Control. В терминале Ctrl + C прерывает команду |
| Caps Lock | Короткое нажатие до 250 мс переключает регистр. Удержание работает как Super |

- Alt + C/V копирует и вставляет через Ctrl + Insert и Shift + Insert.
  Для терминалов [Ghostty](ghostty/README.md) и [VS Code](vscode/README.md)
  настроена вставка из системного буфера.
- Alt + Space и Win + Shift переключают US/RU. Для этого в KDE действие
  «Переключиться на следующую раскладку» должно быть назначено на Alt + Shift.
- Win + Space открывает KRunner в KDE или Rofi в Hyprland.
- Alt + Tab переключает окна, с Shift — в обратном порядке.
- Alt + ←/→ переходит в начало или конец строки. Alt + ↑/↓ отправляет
  Ctrl + Home/End для перехода к началу или концу документа.
- Win + ←/→ перемещает курсор по словам. Win + Backspace/Delete удаляет
  слово.

Некоторые приложения трактуют эти сочетания по-своему. Для временного
отключения переназначений выполни `sudo systemctl stop keyd`, для возврата
— `sudo systemctl start keyd`.

## Профиль macOS

Выполни [первую установку nix-darwin](nix/README.md#macos-на-apple-silicon).
Затем сохрани [локальные файлы VS Code](vscode/README.md) и подключи
[профиль Mac](.dotter/README.md#первый-запуск-на-mac) от имени пользователя.

```sh
dotter -l .dotter/macos.toml --dry-run
dotter -l .dotter/macos.toml
```

## JupyterHub

На рабочей станции открой [локальный Hub](http://127.0.0.1:28473) в браузере.

Для подключения с другого компьютера [SSH](nix/modules/services.nix) принимает
только ключи. На каждом новом устройстве владельца создай свою пару ключей.
Добавь содержимое файла `.pub` отдельной строкой в
`openssh.authorizedKeys.keys` в [users.nix](nix/modules/users.nix) и примени
конфигурацию NixOS. Приватный ключ остаётся на устройстве.

На MacBook открой SSH-туннель из своей учётной записи без `sudo` и оставь
терминал открытым. Для другого клиента подставь путь к его приватному ключу.
Если адрес рабочей станции изменился, замени IP в команде.

```sh
ssh -N -i ~/.ssh/nixos-home-pc -o IdentitiesOnly=yes -o ExitOnForwardFailure=yes \
  -L 127.0.0.1:28473:127.0.0.1:28473 lostimagination@192.168.1.34
```

Открой [Hub](http://127.0.0.1:28473) в браузере на клиенте и введи
системный логин и пароль NixOS. Hub слушает только
`127.0.0.1:28473`. Если порт занят на клиенте, замени первый `28473` в команде
на `28474` и открой `http://127.0.0.1:28474`.

### Python и CUDA

Для проверки на этом ПК выбери в JupyterLab ядро `Python 3.12 (gpu-check)`.
Его окружение и `uv.lock` находятся в `~/notebooks/gpu-check` у владельца.
Для нового проекта выполни в терминале JupyterLab следующие команды.
Сервер предоставляет Python 3.12 из Nix и пути к библиотекам для пакетов PyPI.

```sh
uv init --bare --vcs none --python 3.12 ~/notebooks/example
cd ~/notebooks/example
uv add --dev ipykernel
uv add numpy torch
uv run python -m ipykernel install --user --name example --display-name "Python 3.12 (example)"
```

Обнови список ядер в JupyterLab и проверь GPU в ячейке выбранного ядра.

```python
import torch

assert torch.cuda.is_available()
print(torch.cuda.get_device_name(0))
x = torch.rand(2048, 2048, device="cuda")
y = x @ x
print(y.device, y.shape, torch.isfinite(y).all().item())
```

Добавляй зависимости через `uv add` в каталоге проекта. Сохраняй
`pyproject.toml` и `uv.lock`. После смены пути Python при обновлении NixOS
окружение можно восстановить через `uv sync --locked`. После перемещения проекта
повтори регистрацию ядра с новым путём. Видеопамять общая. Сон ПК приостанавливает
вычисления, закрытие вкладки само по себе не останавливает сервер пользователя.

### Доступ для знакомых

Доступ к Hub есть у владельца `lostimagination` и гостя `esparshina`.
На своём Mac гость открывает туннель из сети `192.168.1.0/24`.
Если ключ имеет нестандартное имя, добавь после `ssh` параметр
`-i ~/.ssh/имя_ключа`.

```sh
ssh -N -o ExitOnForwardFailure=yes \
  -L 127.0.0.1:28473:127.0.0.1:28473 esparshina@192.168.1.34
```

Оставь туннель открытым и войди в [Hub](http://127.0.0.1:28473) под
логином `esparshina` с паролем её учётной записи NixOS.
Гостевой SSH разрешает только туннель к Hub. В JupyterLab можно запускать
программы от имени гостя, поэтому выдавай доступ только доверенным людям.

Чтобы добавить ещё одного гостя, допиши его публичный ключ в существующий
блок `workstation.jupyterGuests` в [configuration.nix](nix/configuration.nix).

```nix
alice = [ "ssh-ed25519 …" ];
```

Выполни `./nix/nix-switch.sh switch`, затем задай пароль командой
`sudo passwd alice`. Пароли и приватные ключи не помещай в Git или Nix.

Для отзыва доступа сначала останови сервер пользователя и его активные сеансы,
заблокируй пароль, удали запись из списка и выполни `switch`. Проверь
оставшиеся локальные учётки и их SSH-ключи с учётом `users.mutableUsers`.
Данные в домашних каталогах сохраняй отдельно.

### Диагностика

```sh
systemctl status jupyterhub
journalctl -b -u jupyterhub -u jupyter-lostimagination-singleuser
ss -ltn 'sport = :28473'
nvidia-smi
```
