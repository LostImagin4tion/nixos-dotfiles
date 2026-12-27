# VS Code

**В настройках всех профилей отключён Workspace Trust.** Открывай только
доверенные проекты. Чтобы вернуть проверку, убери обе настройки `security.workspace.trust.*`.

| Машина | Настройки | Клавиши | Расширения сверх общих |
| --- | --- | --- | --- |
| Личный Mac | [settings.json](settings.json) | [keybindings.mac.json](keybindings.mac.json) | [personal](extensions.personal.txt) |
| NixOS | [settings.json](settings.json) | [keybindings.nixos.json](keybindings.nixos.json) | [personal](extensions.personal.txt) |
| Рабочий Mac | [settings.mac-work.json](settings.mac-work.json), копируются один раз | [keybindings.mac-work.json](keybindings.mac-work.json) | [mac-work](extensions.mac-work.txt) |

Каталог настроек на macOS — `~/Library/Application Support/Code/User/`,
на NixOS — `~/.config/Code/User/`. Перед первым [применением Dotter](../.dotter/README.md)
закрой редактор и перенеси существующие `settings.json`, `keybindings.json` и каталог
`snippets` в резервную папку. Даже пустой каталог мешает создать ссылку.

На личных машинах настройки и [сниппеты](snippets/) общие. Правки через интерфейс
редактора видны в `git diff`. Не сохраняй в них секреты и локальные пути к SDK.
Settings Sync тоже может перезаписать эти файлы.

На рабочем Mac настройки и сниппеты остаются локальными. Изменения стартового
файла на существующий профиль не влияют.

## Расширения

Dotter устанавливает недостающие расширения из общего [списка](extensions.txt)
и из списка своей группы. Удаление строки оставляет установленное расширение на месте.
Из корня репозитория можно повторить установку и вывести расширения, которых нет
в списках. На рабочем Mac замени `personal` на `mac-work`.

```sh
./vscode/install-extensions.sh personal
code --list-extensions | grep -vixF -f vscode/extensions.txt -f vscode/extensions.personal.txt
```
