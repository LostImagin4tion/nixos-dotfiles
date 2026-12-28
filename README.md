# NixOS and macOS

[Nix](nix/README.md) installs the system and packages. [Dotter](.dotter/README.md) links
settings in the home directory to files in this repository. Run all commands from the root.

## Build and apply

| Profile | Check without activating | Apply the system | Apply the settings |
| --- | --- | --- | --- |
| [Personal Mac](nix/hosts/mac/README.md) | `./nix/switch.sh mac build` | `./nix/switch.sh mac` | `dotter -l .dotter/mac.toml` |
| [Work Mac](nix/hosts/mac-work/README.md) | `./nix/switch.sh mac-work build` | `./nix/switch.sh mac-work` | `dotter -l .dotter/mac-work.toml` |
| [NixOS](nix/hosts/nixos/README.md) | `./nix/switch.sh nixos build --no-link` | `./nix/switch.sh nixos` | `dotter -l .dotter/nixos.toml` |

If the work Mac has a private flake, apply it instead of `mac-work`.
For the first activation, open the guide for your machine.
To update packages or roll back, see the [Nix guide](nix/README.md#update-and-roll-back).

## Where things live

The profile names `mac`, `mac-work` and `nixos` are the same in Nix, Dotter and file names.
Shared configuration is stored once, with only the machine differences next to it.

| What to change | Shared | Machine differences |
| --- | --- | --- |
| System and packages | [nix/modules](nix/modules/) | [nix/hosts](nix/hosts/), one directory per machine |
| Application settings | `<app>/<file>` | A file with the profile name, such as [fish/mac.fish](fish/mac.fish) |
| Which settings to link | [global.toml](.dotter/global.toml) | `.dotter/<profile>.toml` |

- [VS Code](vscode/README.md) · [Ghostty](ghostty/README.md) · [Fish](fish/README.md) · [Starship](starship/README.md) · [Zen](zen/README.md)
- [Hyprland and keyboard](hypr/README.md) · [Waybar](waybar/README.md) · [Rofi](rofi/README.md) · [Wlogout](wlogout/README.md) · [Wofi](wofi/README.md)
- [JupyterHub and CUDA](nix/hosts/nixos/README.md#jupyterhub) · [Workstation checks](nix/hosts/nixos/AUDIT.md)

## Making changes

Add new modules to Git before building the flake. In lists longer than three
elements, put each element on its own line. Split long lambdas and objects
across lines, and use separate tables in TOML.
