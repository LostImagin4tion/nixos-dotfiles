# Starship

[starship.toml](starship.toml) is shared by all machines. Edit `format` to change what
the prompt shows and `palettes.catppuccin_mocha` to change its colors.
Fish loads it from [common.fish](../fish/common.fish) on the Macs
and from [programs.nix](../nix/modules/nixos/programs.nix) on NixOS.

Git and Arc branches share the same style. The `custom.arc_branch` module runs
only on macOS. It finds the mount point with `df` and reads the branch
from `.arc/HEAD`. Outside Arc, the block is hidden.
