# Personal Mac on Apple Silicon

Run all commands from the repository root. [Build and apply](../../../README.md#build-and-apply) · [Update and roll back](../../README.md#update-and-roll-back)

## First run

1. Install [Nix](https://nixos.org/download/#nix-install-macos) and open a new terminal.
   If Determinate Nix manages the daemon, add `nix.enable = false` to [default.nix](default.nix).
2. Set `programs.mas.user` in [applications.nix](applications.nix) to the macOS user
   who is signed in to the App Store.
   The profile installs PDFgear through `mas` without Homebrew.
3. Unpack [Xcode 27.2](https://developer.apple.com/download/all/?q=Xcode%2027.2)
   into `/Applications`, or use an installed copy of the same version.
   When you change `darwin.xcode_27_2`, repeat the import with the matching Xcode.

```sh
nix-store --add-fixed --recursive sha256 /Applications/Xcode.app
nix --extra-experimental-features 'nix-command flakes' build --no-link ./nix#darwinConfigurations.mac.system
```

Before activation, back up any manual changes to `/etc/pam.d/sudo_local`.
The profile enables Touch ID for `sudo`. If files in `/etc` conflict,
compare them with the proposed versions first.

```sh
sudo nix --extra-experimental-features 'nix-command flakes' run ./nix#darwin-rebuild -- switch --flake ./nix#mac
sudo xcode-select --switch /Applications/NixApps/Xcode.app/Contents/Developer
xcode-select -p
xcrun --sdk macosx --show-sdk-path
```

If macOS blocks app updates, allow Ghostty in
**Privacy & Security** → **App Management**.
In a new terminal, set up [Dotter](../../../.dotter/README.md) and switch to [Fish](../../../fish/README.md).

## Applications

Apps for the personal Mac are in [applications.nix](applications.nix), tools are
in [development.nix](development.nix), and everything shared by both Macs is in [modules/darwin](../../modules/darwin/).
Add apps that need no CLI wrapper to `workstation.macApps`.
nix-darwin manages `/Applications/NixApps`. Keep personal files outside it.
The name has no space because some builds split the Xcode SDK path on spaces.

When moving from the old name, close the apps in that folder and rename it to
`NixApps` before the first `switch`. If the new directory already exists, compare
the contents first. After switching, select Xcode again as described above.

- Telegram for macOS, Zen, Bruno, Podman Desktop, Steam and Office come from [brew-nix](https://github.com/BatteredBunny/brew-nix).
  Activate Office separately on a new Mac. The profile installs only Word, Excel and PowerPoint.
- In Podman Desktop, set **Path to Podman Binary** to `/run/current-system/sw/bin/podman`.
  Check `podman machine list`. The service from [podman.nix](podman.nix) creates
  the `/var/run/docker.sock` link when the Podman machine starts.
- `fixup` is disabled for Spotify and Zoom to preserve their signatures.

## AmneziaVPN

The service runs from `/Applications/AmneziaVPN.app`. Use the signed
installer from the flake. Unpacking the app into the Nix Store loses part of the signature.
In Fish, check the package signature before running it.

```fish
set pkg (nix build --no-link --print-out-paths ./nix#amneziavpn-installer)
pkgutil --check-signature "$pkg"
```

To install or update, run `open "$pkg"`. The installer interrupts
the VPN connection. A regular `./nix/switch.sh mac` does not start it.

## Development

- After changing the compiler or SDK path, recreate the CMake cache. Use
  `OpenMP::OpenMP_CXX` for OpenMP and `Vulkan::Vulkan` for Vulkan. When calling
  `clang++ -fopenmp` directly, pass the paths to the OpenMP headers and library.
- For X11, add `target_include_directories(app PRIVATE ${X11_INCLUDE_DIR})`
  if the `X11::X11` target did not pass both header directories.
- Check Vulkan with `vulkaninfo --summary` and `pkg-config --modversion vulkan`.
  To compile shaders, use `pkg-config --cflags --libs shaderc`.
  In the current nixpkgs, the static `shaderc_combined` does not link on this Mac.
  nixpkgs has no macOS builds of `vkconfig`, `vkcube`, `vkvia`, `spirv-reflect`
  or `spirv-remap`. If you need them, install them temporarily with the LunarG SDK.
- Add TeX packages to `texliveSmall.withPackages`. To find the path for personal
  styles, run `kpsewhich -var-value=TEXMFHOME`.
