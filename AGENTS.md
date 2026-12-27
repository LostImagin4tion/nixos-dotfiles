# Работа с nixos-dotfiles

Это рабочие конфиги трёх реальных машин. Отвечай по-русски, коротко и по делу.
Начни с `git status -sb`, [README](README.md) и README нужного каталога.
Перед правкой проверь актуальные файлы и целевую ОС. На диске, в Git и в
активном поколении Nix могут быть разные версии.

## Договорённости с владельцем

- В корне из файлов оставляй только `README.md` и этот `AGENTS.md`.
  Общие flake и lock-файл живут в `nix/`. Конфиги и скрипты сборки разделены
  между `nix/darwin/` и `nix/nixos/`. У каждого каталога
  первого уровня, включая `.dotter/`, есть README с назначением и применением.
- Nix управляет системой и пакетами, Dotter связывает пользовательские файлы.
  Владелец отказался от Home Manager. Миграции с GNU Stow, Zsh и Kitty
  завершены. Текущий набор — Dotter, Fish, Starship и Ghostty.
- Во **всех** конфигах списки и массивы из четырёх и более элементов пиши
  по одному элементу на строку. Длинные лямбды и объекты разбивай на строки,
  поля располагай отдельно. В TOML предпочитай отдельные таблицы.
- Сохраняй чужие изменения, включая правки из интерфейса VS Code. Проверяй
  `git diff` и `git diff --cached`, добавляй только свои файлы или фрагменты.
  Локальные коммиты оформляй как `[nix] add guest access` — область в скобках,
  английское описание со строчной буквы. Для MacBook используй `[nix-darwin]`.
  По умолчанию оставляй коммиты локально и сохраняй существующую историю.
- Для аудита сначала дай рекомендации. Исправления выполняй по запросу.
  В [nix/nixos/AUDIT.md](nix/nixos/AUDIT.md) оставляй только открытые вопросы.
  Владелец убрал тесты из репозитория. Проверяй изменения точечно,
  временные сценарии и результаты держи вне дерева проекта.
- Различай правку, сборку, активацию и проверку на устройстве. В отчёте
  укажи, что применено, что проверено и что требует реального Mac или ПК.

## Куда вносить изменения

| Задача | Где править |
| --- | --- |
| Входы и выходы Nix | [nix/flake.nix](nix/flake.nix) и [nix/flake.lock](nix/flake.lock) общие для обеих ОС. Обновляй только нужный вход. Сохраняй `system.stateVersion` при обычном обновлении пакетов. |
| NixOS 26.11, x86_64-linux | [nix/nixos/configuration.nix](nix/nixos/configuration.nix) подключает модули и задаёт параметры машины `nixos-lostimagination`. Новые модули регистрируй в `imports`. |
| Пакеты Linux | [system-packages.nix](nix/nixos/modules/system-packages.nix) для всех, [users.nix](nix/nixos/modules/users.nix) для владельца `lostimagination`. В [programs.nix](nix/nixos/modules/programs.nix) включены программы и интеграции, в [services.nix](nix/nixos/modules/services.nix) — службы. |
| macOS, Apple Silicon | [Личный mac](nix/darwin/configuration.nix) и [рабочий mac-work](nix/darwin/work/README.md) используют отдельные модули и скрипты. Учитывай различие логинов личного Mac `lostimagin4tion` и Linux `lostimagination`. |
| Домашние конфиги | [Пути Dotter](.dotter/global.toml) для [NixOS](.dotter/nixos.toml) и [личного Mac](.dotter/macos.toml). Для [рабочего Mac](.dotter/work/README.md) свои файлы, [пути](.dotter/work/global.toml) и кэш в `.dotter/work/`. При добавлении конфига проверь и путь, и включение пакета в нужный профиль. |

## Проверка и применение

Команды выполняй из корня. Выбирай проверки по изменённым файлам.
При сборке flake из Git новые файлы видны после добавления в индекс.
Добавляй нужные исходники адресно, без секретов, кэшей и ссылок `result`.

Для проверки flake выполни `nix flake check ./nix --all-systems --no-build --no-update-lock-file`.
Эта команда проверяет вычисление конфигурации. Сборку и работу приложений
проверяй отдельно на каждой целевой ОС.

| Цель | Команда без активации | Применение на целевой машине |
| --- | --- | --- |
| NixOS | `./nix/nixos/switch.sh build --no-link` | `./nix/nixos/switch.sh switch` |
| Личный Mac | `./nix/darwin/switch.sh build` | `./nix/darwin/switch.sh switch` |
| Рабочий Mac | `./nix/darwin/work/switch.sh build` | Используй расширенный flake машины, если он подключён. |
| Dotter на рабочем Mac | `./.dotter/work/deploy.sh --dry-run` | `./.dotter/work/deploy.sh` |
| Dotter на Linux | `dotter -l .dotter/nixos.toml --dry-run` | `dotter -l .dotter/nixos.toml` |
| Dotter на личном Mac | `dotter -l .dotter/macos.toml --dry-run` | `dotter -l .dotter/macos.toml` |

Скрипты сборки без аргументов выполняют `switch`. У NixOS `test` **активирует**
поколение до перезагрузки, `boot` готовит следующую загрузку. Откат поколения
не восстанавливает домашние файлы. См. [обновление и откат](nix/README.md#обновление-и-откат).

- Для документации проверь ссылки и `git diff --check`. Для скриптов используй
  `bash -n`, `sh -n` или `fish -n` в зависимости от интерпретатора.
- [Dotter](.dotter/README.md) запускай от обычного пользователя. Перед первым
  развёртыванием сохрани существующие настройки. При конфликте сравни файлы,
  проверь частично созданные ссылки. `undeploy` снимает все ссылки из
  текущего кэша. Кэш и `.dotter/local.toml` оставляй вне Git.
- Симлинки ведут в рабочее дерево. Изменение связанного файла может сразу
  повлиять на сеанс. Обычно достаточно перечитать конфиг в приложении.
  Не запускай установку пакетов или системный `switch` ради правки README.

## Общая среда

- [Ghostty](ghostty/README.md) и [Starship](starship/README.md) общие для личных машин.
  Тема Catppuccin Mocha, шрифт RobotoMono Nerd Font. На Mac проверь
  переопределения в `~/Library/Application Support/com.mitchellh.ghostty/`.
- На NixOS Fish и Starship настраиваются через Nix. На личном Mac [Fish](fish/README.md)
  получает Starship через `conf.d/dotfiles-macos.fish`. Оставляй личный
  `config.fish` на месте. Инициализация `plugin-git` через `__git.init` уже
  есть в Nix на обеих ОС. Оболочка входа на Mac выбирается отдельно через `chsh`.
- [VS Code](vscode/README.md) ставится через Nix. Dotter связывает общие
  `settings.json` и `snippets/` на личных машинах, на Linux — `keybindings.json`, на личном Mac —
  `keybindings.macos.json`. Workspace Trust отключён осознанно.
  Учётные данные, историю, кэш, личные пути к SDK и Git-авторство держи локально.
- [Хук Dotter](.dotter/post_deploy.sh) проверяет все три ссылки VS Code на личных машинах.
  [Установщик](vscode/install-extensions.sh) через CLI `code` добавляет
  недостающие расширения из [списка](vscode/extensions.txt). Удаление строки
  из списка оставляет установленное расширение на месте.
- Для рабочего Mac используй только [рабочий Dotter](.dotter/work/README.md).
  Для [Fish](fish/work/dotfiles-work.fish), [Ghostty](ghostty/work/config.ghostty),
  [Starship](starship/work/starship.toml) и [VS Code](vscode/work/settings.json) используй
  подкаталоги `work/` в существующих каталогах. Не смешивай файлы двух Mac.
  Внутренние инструменты и настройки храни в отдельном репозитории.
- Для пробного развёртывания каждого профиля Dotter задай отдельные временные
  `HOME`, `XDG_CONFIG_HOME`, `--cache-file` и `--cache-directory`. Подставь в
  `PATH` тестовую команду `code`, которая на `--list-extensions` выводит
  список расширений из `vscode/extensions.txt` или `vscode/work/extensions.txt`. Так можно проверить ссылки и `undeploy` без установки
  расширений в работающий редактор.

## Рабочая станция

- Загрузка через [systemd-boot](nix/nixos/modules/boot.nix), тайм-аут 30 секунд,
  лимит 20 поколений. Windows на отдельном SSD работает через
  [windows-esp.nix](nix/nixos/modules/windows-esp.nix) с `HD1b`. Сохраняй эту
  привязку и не возвращай удалённую инструкцию по настройке dual boot.
  [hardware-configuration.nix](nix/nixos/modules/hardware-configuration.nix)
  сгенерирован под конкретные диски. Драйвер и контейнерный инструментарий
  NVIDIA заданы в [nvidia.nix](nix/nixos/modules/nvidia.nix).
- Для AmneziaVPN на Linux в `programs.nix` есть исправление ключей шлюза
  для nixpkgs#474746. Перед его удалением проверь подключение с новой сборкой.
- SDDM предлагает KDE Plasma и [Hyprland через UWSM](hypr/README.md).
  Hyprland использует Lua. Путь к порталу приходит из [environment.nix](nix/nixos/modules/environment.nix).
  Waybar, SwayNC, Hyprpaper и Hypridle привязаны к сеансу Hyprland.
  [Waybar](waybar/README.md) открывает [Wlogout](wlogout/README.md), выход
  из сеанса через `uwsm stop`. Для запуска приложений используется
  [Rofi](rofi/README.md). [Тема Wofi](wofi/README.md) в Dotter не включена.
- Для проверки синтаксиса используй `Hyprland --verify-config -c "$HOME/.config/hypr/hyprland.lua"`
  после проверки ссылки Dotter. В сеансе проверь `hyprctl configerrors`,
  `hyprctl monitors all` и `systemctl --user status waybar swaync hyprpaper hypridle`.
  Режим MSI 3840×2160 при 120 Гц с масштабом 5/3, сон и DDC/CI проверяй
  на физическом ПК. В Hyprland через 30 минут простоя возможен сон во время вычислений.

### Клавиатура

[keyd](nix/nixos/modules/keyboard.nix) меняет физические клавиши до обработки
в KDE и Hyprland. В [bindings.lua](hypr/.config/hypr/modules/bindings.lua)
используются уже логические модификаторы. Раскладки символов остаются US/RU.

- Физический Alt соответствует Command, Win — Option, Ctrl остаётся Ctrl.
  По умолчанию keyd отправляет для Alt сочетания с Ctrl, для Win — с Alt.
  Удержание Caps Lock даёт Super, короткое нажатие до 250 мс меняет регистр.
- Alt+Space и Win+Shift переключают язык. В KDE это логическое Alt+Shift.
  Для Hyprland важен порядок отпускания Shift перед Alt в макросе keyd.
  Проверь также Alt+Tab и Alt+Shift+Tab без смены языка.
- Win+Space открывает поиск. В Hyprland Caps Lock+Space открывает Rofi,
  Caps Lock+T — Ghostty. Alt+C/V отправляют Ctrl+Insert и Shift+Insert.
  [linux.ghostty](ghostty/linux.ghostty) и сочетания VS Code на Linux
  обеспечивают работу с системным буфером. Ctrl+C в терминале прерывает команду.

## JupyterHub, SSH и GPU

- [JupyterHub](nix/nixos/README.md#jupyterhub) запускается через systemd и слушает
  только `127.0.0.1:28473`. С Mac используй SSH-туннель без `sudo`.
  Проверь актуальный LAN-адрес станции. На обоих Mac ключ называется
  `~/.ssh/nixos-home-pc`, у каждого своя пара. Локальные псевдонимы SSH
  не управляются Dotter.
- SSH принимает только ключи. Приватный ключ создаётся и остаётся на клиенте.
  В Nix попадает только публичная часть `.pub`. Не сохраняй пароли, токены
  и приватные ключи в репозитории, Nix Store, аргументах команд или отчётах.
  При замене ключа проверь новый вход во втором сеансе до удаления старого.
- Владелец описан в `users.nix`. Список `workstation.jupyterGuests` в
  [configuration.nix](nix/nixos/configuration.nix) задаёт гостей конкретного ПК.
  [Модуль Hub](nix/nixos/modules/jupyterhub.nix)
  создаёт отдельные учётки Linux с домашними каталогами `0700`, настраивает
  SSH и список входа в Hub. Гость `esparshina` входит в группу `jupyter-guests`.
  Для этой группы по SSH из `192.168.1.0/24` разрешён только туннель к Hub
  без shell и SFTP. У владельца остаётся обычный SSH-доступ.
- В браузере Hub отдельно проверяет системный пароль через PAM. SystemdSpawner
  запускает JupyterLab с UID вошедшего пользователя. Терминал и ноутбуки
  выполняют код от его имени. Пользователи делят ресурсы ПК, включая RTX 5070 Ti.
  Сохраняй доступ к устройствам CUDA, `JUPYTER_PATH` и пути к библиотекам Nix.
- У каждого пользователя свои ядра и окружения. Для CUDA используются
  [Python 3.12, uv и ipykernel](nix/nixos/README.md#ядро-python-с-cuda).
  У владельца было проверено ядро `gpu-check` в `~/notebooks/gpu-check`.
  Доступность GPU проверяй вычислением в выбранном ядре.
- Перед изменением службы проверь активные серверы и вычисления. Перезапуск
  Hub может прервать работу. Для диагностики используй `systemctl status jupyterhub sshd`,
  `systemctl list-units 'jupyter-*-singleuser.service'`, `ss -ltn 'sport = :28473'`
  и `curl -fsS http://127.0.0.1:28473/hub/health`. Проверка HTTP подтверждает
  доступность Hub. Вход, запуск ядра и соединение с Mac проверяются отдельно.

## macOS

- При первом запуске [личного](nix/darwin/README.md) или [рабочего Mac](nix/darwin/work/README.md) проверь, кто управляет
  демоном Nix и какой пользователь вошёл в App Store. При смене версии Xcode
  на личном Mac повтори импорт и проверь `xcode-select -p` и `xcrun --sdk macosx --show-sdk-path`.
- Для интерактивного `sudo` используй Ghostty с Touch ID. Разрешение macOS
  «Управление приложениями» выдаётся отдельно каждому терминалу.
- Чтобы проверить, применена ли конфигурация, сравни вывод
  команды сборки своего профиля с флагом `--print-out-paths` с `readlink /run/current-system`.
  После `switch` проверяй команды в новом сеансе Fish через `type -a`.
  Уже открытый терминал или VS Code может сохранить старые пути.

### Выбор и замена приложений

- Предпочитай готовые пакеты из закреплённого `nixpkgs`. Перед выводом,
  что пакета нет на Mac, проверь его в `darwinConfigurations.mac.pkgs`
  и попробуй собрать для `aarch64-darwin`. В профиль добавляй нужные программы
  и инструменты. Транзитивные зависимости подтянет Nix.
- Для исключений есть `brew-nix` и `brew-api`. Homebrew для них не нужен.
  `linkFarm` в [личном профиле](nix/darwin/configuration.nix) размещает Xcode, а [рабочий модуль](nix/darwin/work/applications.nix) выбирает только
  нужные `.app` без обёрток CLI и Microsoft AutoUpdate. У Steam внутри ZIP
  лежит tar-архив. PDFgear устанавливает `mas` через App Store.
- Spotify берётся с сайта издателя. Несмотря на метку `latest`, версию
  определяет [вход `spotify-dmg` в lock-файле](nix/README.md#обновление-и-откат).
  У Spotify и Zoom отключён `fixup` для сохранения подписи издателя.
- Переноси приложения по одному. Сверь идентификатор приложения, подпись и
  папку профиля. Например, Telegram для macOS (`ru.keepcoder.Telegram`) и
  Telegram Desktop используют разные профили. Сохрани данные, запусти копию
  из `/Applications/NixApps` по полному пути и проверь старый профиль до
  удаления дубликата. Личные данные храни вне управляемого каталога приложений.
- [AmneziaVPN](nix/darwin/README.md#amneziavpn) устанавливается отдельно из подписанного
  пакета `./nix#amneziavpn-installer`. Служба привязана к `/Applications/AmneziaVPN.app`
  и нужна в том числе для VLESS. Сохраняй автозапуск. Перед переустановкой
  или перезапуском службы согласуй разрыв VPN с владельцем.

### Инструменты разработки

- Владелец пока предпочитает общую среду без `devShell`. Для проверки
  [LLVM, OpenMP, X11 и Vulkan](nix/darwin/README.md#разработка) собирай небольшой
  пример в новом временном каталоге. Сверяй пути в `CMakeCache.txt` с Nix Store.
  Не меняй соседние проекты и их пресеты ради проверки профиля.
- При сокращении `PKG_CONFIG_PATH` проверяй `pkg-config --cflags --libs libpq`.
  Даже для `--cflags` утилита `pkgconf` ищет зависимости из `Requires.private`.
- Для Java владелец выбрал `JAVA_HOME` без системной ссылки на JDK.
  Проверяй `"$JAVA_HOME/bin/java" -version`. Утилита `/usr/libexec/java_home`
  может не видеть эту установку.
- В `/usr/local` остались рабочие компоненты. `vkvia` загружает
  `lib/libvulkan.1.dylib`, а манифесты в `share/vulkan` указывают на MoltenVK
  и слои Vulkan. Поддержку `/var/run/docker.sock` обеспечивает отдельный
  `podman-mac-helper` в `/usr/local/podman`. Перед очисткой проверяй зависимости.
