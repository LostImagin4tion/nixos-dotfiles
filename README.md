# NixOS • nixos-lostimagination

Рабочая станция на NixOS 26.11. Все команды ниже запускаются из корня репозитория.
Скрипт `nix-switch.sh` находит [flake](nix/flake.nix) рядом с собой.
Новые модули нужно добавить в Git перед сборкой, иначе Nix их не увидит.

## Что где лежит

| Каталог | Назначение |
| --- | --- |
| [nix](nix/README.md) | Сборка NixOS, загрузчик, драйверы, Fish и JupyterHub |
| [hypr](hypr/README.md) | Управление окнами, рабочими столами и горячими клавишами в Hyprland |
| [kitty](kitty/README.md) | Шрифт и цвета терминала Kitty |
| [starship](starship/README.md) | Приглашение командной строки с текущим каталогом и веткой Git |
| [rofi](rofi/README.md) | Поиск и запуск приложений по Super + Space |
| [waybar](waybar/README.md) | Верхняя панель с рабочими столами, часами и состоянием системы |
| [wlogout](wlogout/README.md) | Меню блокировки, выхода и выключения компьютера |
| [wofi](wofi/README.md) | Оформление альтернативного меню запуска Wofi |

## Сборка и обновления

```sh
./nix/nix-switch.sh build --no-link
./nix/nix-switch.sh test
./nix/nix-switch.sh switch
```

`test` временно активирует систему. `switch` также обновляет меню загрузки,
`boot` готовит изменения только для следующего старта. Для отката выбери
предыдущее поколение в systemd-boot или выполни `sudo nixos-rebuild switch --rollback`.
Откат поколения не откатывает файлы в домашнем каталоге.

- Для проверки SSH и JupyterHub в двух виртуальных машинах выполни
  `nix flake check ./nix -L`. Нужен KVM.
- Для осознанного обновления пакетов в пределах 26.11 выполни
  `nix flake update --flake ./nix nixpkgs`, проверь изменения в [nix/flake.lock](nix/flake.lock)
  и повтори сборку.
- [Добавление Windows со второго SSD](nix/dual-boot.md) требует однократной
  проверки имени раздела в EDK2 UEFI Shell.
- [Аудит конфигов](nix/AUDIT.md) содержит рекомендации по рабочему столу,
  замене GNU Stow и настройке загрузки.

## Fish и терминал

После первой активации войди в новую сессию. Kitty использует оболочку
из учётной записи. NixOS подключает Starship и Git-сокращения Fish.
На новой машине для установки темы и конфига терминала сначала проверь ссылки.

```sh
stow --simulate --verbose --no-folding --target="$HOME" kitty starship
stow --no-folding --target="$HOME" kitty starship
```

## JupyterHub

На рабочей станции открой [локальный Hub](http://127.0.0.1:8000).
Для входа с другого компьютера оставь открытым SSH-туннель и открой тот же
адрес в браузере на клиенте. Подставь актуальный IP рабочей станции.

```sh
ssh -N -o ExitOnForwardFailure=yes -L 127.0.0.1:8000:127.0.0.1:8000 lostimagination@192.168.1.34
```

Вход в Hub использует системный логин и пароль. Порт 8000 слушает только
loopback. Если на клиенте он занят, замени первый `8000` на `8888` и открой
`http://127.0.0.1:8888`. Существующий SSH владельца сохраняет прежние настройки.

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

По умолчанию разрешён только `lostimagination`. В `nix/configuration.nix`
добавь гостя в `workstation.jupyterGuests`, подставив его публичный ключ.

```nix
workstation.jupyterGuests = {
  alice = [ "ssh-ed25519 …" ];
};
```

Выполни `./nix/nix-switch.sh switch`, затем задай пароль командой
`sudo passwd alice`. Пароли и приватные ключи не помещай в Git или Nix.
Гость открывает туннель своим ключом под своим логином из `192.168.1.0/24`.
Для гостя SSH разрешает только локальную пересылку на Hub. Сам JupyterLab
даёт возможность запускать произвольные программы от имени локальной учётки.
Эта схема подходит для доверенных пользователей.

Для отзыва доступа сначала останови сервер пользователя и его активные сеансы,
заблокируй пароль, удали запись из списка и выполни `switch`. Проверь
оставшиеся локальные учётки и их SSH-ключи с учётом `users.mutableUsers`.
Данные в домашних каталогах сохраняй отдельно.

### Диагностика

```sh
systemctl status jupyterhub
journalctl -b -u jupyterhub -u jupyter-lostimagination-singleuser
ss -ltn 'sport = :8000'
nvidia-smi
```
