# VS Code

**Workspace Trust is disabled in the settings of every profile.** Open only
projects you trust. To restore the check, remove both `security.workspace.trust.*` settings.

| Machine | Settings | Key bindings |
| --- | --- | --- |
| Personal Mac | [settings.json](settings.json) | [keybindings.mac.json](keybindings.mac.json) |
| NixOS | [settings.json](settings.json) | [keybindings.nixos.json](keybindings.nixos.json) |
| Work Mac | [settings.mac-work.json](settings.mac-work.json), copied once | [keybindings.mac-work.json](keybindings.mac-work.json) |

The settings directory is `~/Library/Application Support/Code/User/` on macOS
and `~/.config/Code/User/` on NixOS. Before you first [apply Dotter](../.dotter/README.md),
close the editor and move the existing `settings.json`, `keybindings.json` and
`snippets` directory to a backup folder. Even an empty directory prevents the link from being created.

The personal machines share settings and [snippets](snippets/). Changes made in the editor
interface show up in `git diff`. Do not store secrets or local SDK paths in these files.
Settings Sync can overwrite them too.

On the personal machines, `clangd` from Nix handles C++ code. It looks for `compile_commands.json`
in the `build` directory of the project. `--query-driver` makes it take the header paths from the project's
compiler. Without it, the Nix wrapper mixes in its own libc++ and valid code shows errors.

The Microsoft C++ extension is not used, but the Nsight extension pack can install it again.
`C_Cpp.intelliSenseEngine` keeps it from competing with `clangd`.

On the work Mac, settings and snippets stay local. Changes to the starter
file do not affect an existing profile.

## Extensions

Dotter installs missing extensions from the shared [list](extensions.txt). The work Mac
also uses [its own list](extensions.mac-work.txt). Removing a line leaves the installed
extension in place. From the repository root, you can repeat the installation
and print extensions that are not in the list.

```sh
./vscode/install-extensions.sh
code --list-extensions | grep -vixF -f vscode/extensions.txt
```

On the work Mac, pass the profile name and add its list.

```sh
./vscode/install-extensions.sh mac-work
code --list-extensions | grep -vixF -f vscode/extensions.txt -f vscode/extensions.mac-work.txt
```
