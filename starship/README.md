# Starship

[starship.toml](starship.toml) is shared by all machines. Edit `format` to change what
the prompt shows and `palettes.catppuccin_mocha` to change its colors.
Fish loads it from [common.fish](../fish/common.fish) on the Macs
and from [programs.nix](../nix/modules/nixos/programs.nix) on NixOS.

Next to the Git branch, `git_status` shows how many commits there are to push (up arrow)
and to pull (down arrow). It compares the branch with its upstream as of the last
`git fetch`. The block is hidden when they match or when the branch has no upstream.

Git and Arc branches share the same style. The `custom.arc_branch` module runs
only on macOS. It finds the mount point with `df` and reads the branch
from `.arc/HEAD`. Outside Arc, the block is hidden.
