# VS Code

**В [settings.json](settings.json) отключён Workspace Trust.** Открывай только
доверенные проекты. Чтобы вернуть проверку, убери обе настройки `security.workspace.trust.*`.

Перед первым [применением Dotter](../.dotter/README.md) закрой редактор
и перенеси существующие `settings.json`, `keybindings.json` и каталог `snippets`
в резервную папку. Даже пустой каталог мешает создать ссылку.

| ОС | Каталог | Сочетания клавиш |
| --- | --- | --- |
| macOS | `~/Library/Application Support/Code/User/` | [keybindings.macos.json](keybindings.macos.json) |
| NixOS | `~/.config/Code/User/` | [keybindings.json](keybindings.json) |

Настройки и [сниппеты](snippets/) общие. Правки через интерфейс редактора
видны в `git diff`. Не сохраняй в них секреты и локальные пути к SDK.
Settings Sync тоже может перезаписать эти файлы.

## Расширения

Dotter устанавливает недостающие расширения из [extensions.txt](extensions.txt).
Удаление строки из списка оставляет установленное расширение на месте.
Повторить установку и сверить список можно из корня репозитория.

```sh
./vscode/install-extensions.sh
code --list-extensions | LC_ALL=C sort -fu | diff -u vscode/extensions.txt -
```
