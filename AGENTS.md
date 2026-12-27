# Работа с nixos-dotfiles

Это рабочие конфиги трёх реальных машин. Отвечай по-русски, коротко и по делу.
Начни с `git status -sb`, [README](README.md) и README нужного каталога.
Перед правкой проверь актуальные файлы и целевую ОС. На диске, в Git и в
активном поколении Nix могут быть разные версии.

## Договорённости с владельцем

- В корне из файлов оставляй только `README.md` и этот `AGENTS.md`.
  У каждого каталога первого уровня, включая `.dotter/`, есть README
  с назначением и применением.
- Имена профилей `mac`, `mac-work` и `nixos` одинаковы везде. Так называются выход
  flake, каталог в `nix/hosts/`, профиль Dotter и суффикс файла с отличиями.
- Общее для нескольких машин храни один раз. Для Nix это `nix/modules/`,
  для приложений — файл без суффикса. В `nix/hosts/<профиль>/` и файлах
  с именем профиля оставляй только отличия. Перед правкой общего файла проверь
  все профили, которые его используют.
- Файлы приложения лежат прямо в его каталоге, без вложенного `.config/`.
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
  В [nix/hosts/nixos/AUDIT.md](nix/hosts/nixos/AUDIT.md) оставляй только открытые вопросы.
  Владелец убрал тесты из репозитория. Проверяй изменения точечно,
  временные сценарии и результаты держи вне дерева проекта.
- Различай правку, сборку, активацию и проверку на устройстве. В отчёте
  укажи, что применено, что проверено и что требует реального Mac или ПК.

## Куда вносить изменения

| Задача | Где править |
| --- | --- |
| Входы и выходы Nix | [nix/flake.nix](nix/flake.nix) и [nix/flake.lock](nix/flake.lock) общие для обеих ОС. Обновляй только нужный вход. Сохраняй `system.stateVersion` при обычном обновлении пакетов. |
| Все машины | [nix/modules/common.nix](nix/modules/common.nix) задаёт Fish, шрифт, Neovim и настройки Nix. |
| NixOS 26.11, x86_64-linux | [Общие модули](nix/modules/nixos/default.nix) описывают систему, [hosts/nixos](nix/hosts/nixos/default.nix) — железо, загрузку и гостей. Новые модули регистрируй в `imports`. |
| Пакеты Linux | [system-packages.nix](nix/modules/nixos/system-packages.nix) для всех, [users.nix](nix/modules/nixos/users.nix) для владельца `lostimagination`. В [programs.nix](nix/modules/nixos/programs.nix) включены программы и интеграции, в [services.nix](nix/modules/nixos/services.nix) — службы, в [hyprland.nix](nix/modules/nixos/hyprland.nix) — весь сеанс Hyprland. |
| macOS, Apple Silicon | Общая часть двух Mac лежит в [modules/darwin](nix/modules/darwin/default.nix), отличия — в [hosts/mac](nix/hosts/mac/default.nix) и [hosts/mac-work](nix/hosts/mac-work/default.nix). Файл из `hosts` дополняет одноимённый общий. Учитывай различие логинов личного Mac `lostimagin4tion` и Linux `lostimagination`. |
| Домашние конфиги | [Пути Dotter](.dotter/global.toml) общие, профили [личного Mac](.dotter/mac.toml), [рабочего Mac](.dotter/mac-work.toml) и [NixOS](.dotter/nixos.toml) выбирают пакеты. При добавлении конфига проверь и путь, и включение пакета в нужный профиль. |

## Проверка и применение

Команды выполняй из корня. Выбирай проверки по изменённым файлам.
При сборке flake из Git новые файлы видны после добавления в индекс.
Добавляй нужные исходники адресно, без секретов, кэшей и ссылок `result`.

Для проверки flake выполни `nix flake check ./nix --all-systems --no-build --no-update-lock-file`.
Эта команда проверяет вычисление конфигурации. Сборку и работу приложений
проверяй отдельно на каждой целевой ОС.

| Цель | Команда без активации | Применение на целевой машине |
| --- | --- | --- |
| NixOS | `./nix/switch.sh nixos build --no-link` | `./nix/switch.sh nixos switch` |
| Личный Mac | `./nix/switch.sh mac build` | `./nix/switch.sh mac switch` |
| Рабочий Mac | `./nix/switch.sh mac-work build` | Используй расширенный flake машины, если он подключён. |
| Dotter на любой машине | `dotter -l .dotter/<профиль>.toml --dry-run` | `dotter -l .dotter/<профиль>.toml` |

Скрипт `nix/switch.sh` без действия выполняет `switch`. У NixOS `test` **активирует**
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

- [Ghostty](ghostty/README.md) и [Starship](starship/README.md) общие для всех машин.
  Тема Catppuccin Mocha, шрифт RobotoMono Nerd Font. На Mac проверь
  переопределения в `~/Library/Application Support/com.mitchellh.ghostty/`.
- На NixOS Fish и Starship настраиваются через Nix. На Mac [Fish](fish/README.md)
  получает Starship через `conf.d/dotfiles-common.fish`. Отличия машин лежат
  в `mac.fish` и `mac-work.fish` и загружаются после него. Оставляй личный
  `config.fish` на месте. Инициализация `plugin-git` через `__git.init` уже
  есть в Nix на обеих ОС. Оболочка входа на Mac выбирается отдельно через `chsh`.
- [VS Code](vscode/README.md) ставится через Nix. Dotter связывает общие
  `settings.json` и `snippets/` на личных машинах, клавиши — из `keybindings.<профиль>.json`.
  На рабочем Mac настройки и сниппеты локальные, `settings.mac-work.json` копируется
  только при первом запуске. Workspace Trust отключён осознанно.
  Учётные данные, историю, кэш, личные пути к SDK и Git-авторство держи локально.
- [Хук Dotter](.dotter/post_deploy.sh) проверяет все три ссылки VS Code
  на личных машинах и клавиши на рабочем Mac.
  [Установщик](vscode/install-extensions.sh) через CLI `code` добавляет
  недостающие расширения из [общего списка](vscode/extensions.txt) и списка группы,
  `extensions.personal.txt` или `extensions.mac-work.txt`. Удаление строки
  из списка оставляет установленное расширение на месте.
- Внутренние инструменты и настройки рабочего Mac храни в отдельном репозитории.
  Он расширяет выход `mac-work`, поэтому имя этого выхода сохраняй.
- Для пробного развёртывания каждого профиля Dotter задай отдельные временные
  `HOME`, `XDG_CONFIG_HOME`, `--cache-file` и `--cache-directory`. Подставь в
  `PATH` тестовую команду `code`, которая на `--list-extensions` выводит
  расширения из списков профиля. Так можно проверить ссылки и `undeploy`
  без установки расширений в работающий редактор.

## Рабочая станция

- Загрузка через [systemd-boot](nix/hosts/nixos/boot.nix), тайм-аут 30 секунд,
  лимит 20 поколений. Windows на отдельном SSD работает через
  [windows-esp.nix](nix/hosts/nixos/windows-esp.nix) с `HD1b`. Сохраняй эту
  привязку и не возвращай удалённую инструкцию по настройке dual boot.
  [hardware-configuration.nix](nix/hosts/nixos/hardware-configuration.nix)
  сгенерирован под конкретные диски. Драйвер и контейнерный инструментарий
  NVIDIA заданы в [nvidia.nix](nix/hosts/nixos/nvidia.nix).
- Для AmneziaVPN на Linux в `programs.nix` есть исправление ключей шлюза
  для nixpkgs#474746. Перед его удалением проверь подключение с новой сборкой.
- SDDM предлагает KDE Plasma и [Hyprland через UWSM](hypr/README.md).
  Hyprland использует Lua. Путь к порталу приходит из [hyprland.nix](nix/modules/nixos/hyprland.nix).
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

[keyd](nix/modules/nixos/keyboard.nix) меняет физические клавиши до обработки
в KDE и Hyprland. В [bindings.lua](hypr/modules/bindings.lua)
используются уже логические модификаторы. Раскладки символов остаются US/RU.

- Физический Alt соответствует Command, Win — Option, Ctrl остаётся Ctrl.
  По умолчанию keyd отправляет для Alt сочетания с Ctrl, для Win — с Alt.
  Удержание Caps Lock даёт Super, короткое нажатие до 250 мс меняет регистр.
- Alt+Space и Win+Shift переключают язык. В KDE это логическое Alt+Shift.
  Для Hyprland важен порядок отпускания Shift перед Alt в макросе keyd.
  Проверь также Alt+Tab и Alt+Shift+Tab без смены языка.
- Win+Space открывает поиск. В Hyprland Caps Lock+Space открывает Rofi,
  Caps Lock+T — Ghostty. Alt+C/V отправляют Ctrl+Insert и Shift+Insert.
  [nixos.ghostty](ghostty/nixos.ghostty) и сочетания VS Code на Linux
  обеспечивают работу с системным буфером. Ctrl+C в терминале прерывает команду.

## JupyterHub, SSH и GPU

- [JupyterHub](nix/hosts/nixos/README.md#jupyterhub) запускается через systemd и слушает
  только `127.0.0.1:28473`. С Mac используй SSH-туннель без `sudo`.
  Проверь актуальный LAN-адрес станции. На обоих Mac ключ называется
  `~/.ssh/nixos-home-pc`, у каждого своя пара. Локальные псевдонимы SSH
  не управляются Dotter.
- SSH принимает только ключи. Приватный ключ создаётся и остаётся на клиенте.
  В Nix попадает только публичная часть `.pub`. Не сохраняй пароли, токены
  и приватные ключи в репозитории, Nix Store, аргументах команд или отчётах.
  При замене ключа проверь новый вход во втором сеансе до удаления старого.
- Владелец описан в `users.nix`. Список `workstation.jupyterGuests` в
  [hosts/nixos](nix/hosts/nixos/default.nix) задаёт гостей конкретного ПК.
  [Модуль Hub](nix/modules/nixos/jupyterhub.nix)
  создаёт отдельные учётки Linux с домашними каталогами `0700`, настраивает
  SSH и список входа в Hub. Гость `esparshina` входит в группу `jupyter-guests`.
  Для этой группы по SSH из `192.168.1.0/24` разрешён только туннель к Hub
  без shell и SFTP. У владельца остаётся обычный SSH-доступ.
- В браузере Hub отдельно проверяет системный пароль через PAM. SystemdSpawner
  запускает JupyterLab с UID вошедшего пользователя. Терминал и ноутбуки
  выполняют код от его имени. Пользователи делят ресурсы ПК, включая RTX 5070 Ti.
  Сохраняй доступ к устройствам CUDA, `JUPYTER_PATH` и пути к библиотекам Nix.
- У каждого пользователя свои ядра и окружения. Для CUDA используются
  [Python 3.12, uv и ipykernel](nix/hosts/nixos/README.md#ядро-python-с-cuda).
  У владельца было проверено ядро `gpu-check` в `~/notebooks/gpu-check`.
  Доступность GPU проверяй вычислением в выбранном ядре.
- Перед изменением службы проверь активные серверы и вычисления. Перезапуск
  Hub может прервать работу. Для диагностики используй `systemctl status jupyterhub sshd`,
  `systemctl list-units 'jupyter-*-singleuser.service'`, `ss -ltn 'sport = :28473'`
  и `curl -fsS http://127.0.0.1:28473/hub/health`. Проверка HTTP подтверждает
  доступность Hub. Вход, запуск ядра и соединение с Mac проверяются отдельно.

## macOS

- При первом запуске [личного](nix/hosts/mac/README.md) или [рабочего Mac](nix/hosts/mac-work/README.md) проверь, кто управляет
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
  Опция `workstation.macApps` в [общем модуле](nix/modules/darwin/applications.nix)
  размещает только нужные `.app` без обёрток CLI и Microsoft AutoUpdate. Через неё
  же [личный профиль](nix/hosts/mac/applications.nix) добавляет Xcode и Steam. У Steam внутри ZIP
  лежит tar-архив. PDFgear устанавливает `mas` через App Store.
- Spotify берётся с сайта издателя. Несмотря на метку `latest`, версию
  определяет [вход `spotify-dmg` в lock-файле](nix/README.md#обновление-и-откат).
  У Spotify и Zoom отключён `fixup` для сохранения подписи издателя.
- Переноси приложения по одному. Сверь идентификатор приложения, подпись и
  папку профиля. Например, Telegram для macOS (`ru.keepcoder.Telegram`) и
  Telegram Desktop используют разные профили. Сохрани данные, запусти копию
  из `/Applications/NixApps` по полному пути и проверь старый профиль до
  удаления дубликата. Личные данные храни вне управляемого каталога приложений.
- [AmneziaVPN](nix/hosts/mac/README.md#amneziavpn) устанавливается отдельно из подписанного
  пакета `./nix#amneziavpn-installer`. Служба привязана к `/Applications/AmneziaVPN.app`
  и нужна в том числе для VLESS. Сохраняй автозапуск. Перед переустановкой
  или перезапуском службы согласуй разрыв VPN с владельцем.

### Инструменты разработки

- Владелец пока предпочитает общую среду без `devShell`. Для проверки
  [LLVM, OpenMP, X11 и Vulkan](nix/hosts/mac/README.md#разработка) собирай небольшой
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
