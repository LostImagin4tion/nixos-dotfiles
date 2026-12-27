# NixOS

Команды выполняй из корня репозитория. [Сборка и применение](../../../README.md#сборка-и-применение) · [Обновление и откат](../../README.md#обновление-и-откат)

[default.nix](default.nix) задаёт железо, загрузку и гостей рабочей станции.
Остальное лежит в [modules/nixos](../../modules/nixos/).
[Аудит](AUDIT.md) содержит открытые вопросы.
Команда `./nix/switch.sh nixos test` применяет изменения до перезагрузки,
`./nix/switch.sh nixos boot` готовит их к следующей загрузке.
После входа подключи [Dotter](../../../.dotter/README.md) и проверь [Hyprland](../../../hypr/README.md).

## JupyterHub

[Hub](http://127.0.0.1:28473) слушает только локальный адрес.
Для доступа с Mac оставь SSH-туннель открытым и войди в Hub с логином и паролем NixOS.

```sh
ssh -N -i ~/.ssh/nixos-home-pc -o IdentitiesOnly=yes -o ExitOnForwardFailure=yes \
  -L 127.0.0.1:28473:127.0.0.1:28473 lostimagination@192.168.1.34
```

Ключи владельца заданы в [users.nix](../../modules/nixos/users.nix). Для гостя подставь его
логин и путь к ключу. [Гостевой доступ](../../modules/nixos/jupyterhub.nix) по SSH ограничен
туннелем из `192.168.1.0/24` к Hub. В JupyterLab гость может выполнять код на рабочей станции.

- Для выдачи доступа добавь имя пользователя и список публичных ключей в
  [`workstation.jupyterGuests`](default.nix), примени профиль и задай пароль через `sudo passwd имя`.
- Для отзыва останови сервер и сеансы гостя, заблокируй пароль, удали запись
  и примени профиль. Проверь оставшиеся учётные записи и ключи SSH.

## Ядро Python с CUDA

В терминале JupyterLab создай окружение и зарегистрируй ядро.

```sh
uv init --bare --vcs none --python 3.12 ~/notebooks/example
cd ~/notebooks/example
uv add --dev ipykernel
uv add numpy torch
uv run python -m ipykernel install --user --name example --display-name "Python 3.12 (example)"
```

В выбранном ядре проверь `torch.cuda.is_available()` после `import torch`.
Для восстановления окружения используй `uv sync --locked`.
После переноса проекта повтори регистрацию ядра.
