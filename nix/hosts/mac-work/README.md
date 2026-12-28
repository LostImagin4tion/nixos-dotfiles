# Work Mac on Apple Silicon

The [mac-work profile](default.nix) contains only what differs on this machine. The shared part
of the two Macs is in [modules/darwin](../../modules/darwin/). If you have the private
flake, build and apply that one. It extends the `darwinConfigurations.mac-work` output,
sets the user for services and adds internal tools.

## Build and apply

From the repository root, you can build the base profile and compare the result
with the active generation. For the extended profile, compare the result of its own build.

```sh
./nix/switch.sh mac-work build --print-out-paths
readlink /run/current-system
```

On a new Mac, install [Nix](https://nixos.org/download/#nix-install-macos).
If Determinate Nix manages the daemon, set `nix.enable = false`
in the machine module. To activate the base profile for the first time, run

```sh
sudo nix --extra-experimental-features 'nix-command flakes' run ./nix#darwin-rebuild -- switch --flake ./nix#mac-work
```

For later activations of the base profile, use `./nix/switch.sh mac-work`.
[Home settings](../../../.dotter/README.md) are applied separately.
See [update and roll back](../../README.md#update-and-roll-back).

## Applications and development

- [Shared](../../modules/darwin/applications.nix) and [work](applications.nix) apps
  are installed in `/Applications/NixApps`.
  The commands `betterdisplay`, `bruno`, `code`, `dbeaver-community`, `ghostty`,
  `google-chrome`, `obs`, `podman-desktop` and `studio` start the same copies as the Dock.
  The directory is synced on activation. Keep data and plugins outside it.
- If `system.primaryUser` is set, `mas` installs PDFgear from the App Store
  on activation. Sign in to the App Store as that user first.
- The [development tools](development.nix) use JDK 21. In your IDE, set the JDK path to
  `/run/current-system/sw/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home`.
  Xcode, the Android SDK, the NDK and Ruby versions are installed separately.
  When building Ruby in Fish, keep Homebrew out of `PATH`. Otherwise `ruby-build` picks
  its libraries even when `libyaml` and `readline` are available from Nix.
- The profile installs Python 3.14 with `pip` and `wheel`, and also `uv`.

After an update, open a new Fish session and check the tools you need.

```fish
type -a code java adb rbenv python3
codesign --verify --deep --strict /run/current-system/sw/Library/Java/JavaVirtualMachines/zulu-21.jdk
"$JAVA_HOME/bin/java" -version
pkg-config --modversion openssl libavcodec
```
