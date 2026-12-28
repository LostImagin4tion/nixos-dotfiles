# Fish

On both Macs, [Dotter](../.dotter/README.md) links these files through `conf.d`.

| File | Used on |
| --- | --- |
| [common.fish](common.fish) | Both Macs. Variables, editor, Starship |
| [mac.fish](mac.fish) | Personal Mac. Go and Cargo paths |
| [mac-work.fish](mac-work.fish) | Work Mac. Android and JetBrains paths, rbenv, locale |

`common.fish` loads first because `conf.d` is read in alphabetical order.
Your own `~/.config/fish/config.fish` stays in place. Check that
`starship init fish` and `plugin-git` are not loaded twice.

After activating nix-darwin, check Fish and change the login shell.

```sh
grep -Fx /run/current-system/sw/bin/fish /etc/shells && chsh -s /run/current-system/sw/bin/fish
```

Open a new session. Before removing Fish, restore the system shell with
`chsh -s /bin/zsh`. On NixOS, Fish is configured in [common.nix](../nix/modules/common.nix).
