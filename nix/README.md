# NixOS and nix-darwin

[flake.nix](flake.nix) builds each machine from the shared modules and its own directory.
Run all commands from the repository root. For everyday use, see [build and apply](../README.md#build-and-apply).

| Directory | Contents |
| --- | --- |
| [modules/common.nix](modules/common.nix) | Settings for all three machines |
| [modules/darwin](modules/darwin/) | Shared part of the two Macs |
| [modules/nixos](modules/nixos/) | NixOS desktop, services and users |
| [hosts/mac](hosts/mac/README.md) | Personal Mac differences |
| [hosts/mac-work](hosts/mac-work/README.md) | Work Mac differences |
| [hosts/nixos](hosts/nixos/README.md) | Workstation hardware, boot and guests |

If both Macs need a setting, edit `modules/darwin`. If only one does, edit its
directory in `hosts`. The files share the same names: `applications.nix` for apps
and `development.nix` for development tools.

## Update and roll back

Update only the input you need, then review the changes and rebuild the profile.

```sh
nix flake update --flake ./nix nixpkgs
git diff -- nix/flake.lock
nix flake check ./nix --all-systems --no-build
```

For the app catalog, replace `nixpkgs` with `brew-api`. For the Spotify installer, use
`spotify-dmg`. The `latest` label on Spotify does not update the file in `flake.lock`.
For Zen on NixOS, use `zen-browser`. On the Macs, Zen comes from the app catalog.

| System | Return to the previous generation |
| --- | --- |
| macOS | `sudo darwin-rebuild --rollback` |
| NixOS | `sudo nixos-rebuild switch --rollback`, or pick a generation in systemd-boot |

A system rollback does not change home files. To remove Dotter links,
follow the [separate guide](../.dotter/README.md#roll-back).
