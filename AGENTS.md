# Working with nixos-dotfiles

These are the live configs of three real machines. Reply to the owner in Russian, briefly
and to the point. Write documentation, code comments and commit messages in English.
Start with `git status -sb`, the [README](README.md) and the README of the relevant directory.
Before editing, check the current files and the target OS. The versions on disk, in Git
and in the active Nix generation may differ.

## Agreements with the owner

- Keep only `README.md` and this `AGENTS.md` as files in the root.
  Every top-level directory, including `.dotter/`, has a README
  that explains its purpose and how to apply it.
- The profile names `mac`, `mac-work` and `nixos` are the same everywhere: the flake
  output, the directory in `nix/hosts/`, the Dotter profile and the suffix of files with differences.
- Store anything shared by several machines once. For Nix this is `nix/modules/`,
  for apps it is the file without a suffix. Keep only differences in `nix/hosts/<profile>/`
  and in files with a profile name. Before editing a shared file, check
  every profile that uses it.
- App files sit directly in the app's directory, without a nested `.config/`.
- Nix manages the system and packages, Dotter links user files.
  The owner decided against Home Manager. The migrations from GNU Stow, Zsh and Kitty
  are complete. The current set is Dotter, Fish, Starship and Ghostty.
- In **all** configs, write lists and arrays of four or more elements
  with one element per line. Split long lambdas and objects across lines
  and put each field on its own line. In TOML, prefer separate tables.
- Preserve changes made by others, including edits from the VS Code interface. Check
  `git diff` and `git diff --cached`, and add only your own files or hunks.
  Format local commits as `[nix] add guest access`, with the area in brackets and
  an English description starting with a lowercase letter. Use `[nix-darwin]` for the MacBooks.
  By default, keep commits local and preserve the existing history.
- For an audit, give recommendations first. Make fixes on request.
  Keep only open questions in [nix/hosts/nixos/AUDIT.md](nix/hosts/nixos/AUDIT.md).
  The owner removed tests from the repository. Check changes selectively and
  keep temporary scripts and results outside the project tree.
- Distinguish between an edit, a build, an activation and a check on the device. In the report,
  state what was applied, what was checked and what needs a real Mac or PC.

## Where to make changes

| Task | Where to edit |
| --- | --- |
| Nix inputs and outputs | [nix/flake.nix](nix/flake.nix) and [nix/flake.lock](nix/flake.lock) are shared by both OSes. Update only the input you need. Keep `system.stateVersion` during a regular package update. |
| All machines | [nix/modules/common.nix](nix/modules/common.nix) sets up Fish, the font, Neovim and Nix settings. |
| NixOS 26.11, x86_64-linux | The [shared modules](nix/modules/nixos/default.nix) describe the system, [hosts/nixos](nix/hosts/nixos/default.nix) describes hardware, boot and guests. Register new modules in `imports`. |
| Linux packages | [system-packages.nix](nix/modules/nixos/system-packages.nix) is for everyone, [users.nix](nix/modules/nixos/users.nix) is for the owner, `lostimagination`. Programs and integrations are enabled in [programs.nix](nix/modules/nixos/programs.nix), services in [services.nix](nix/modules/nixos/services.nix), and the whole Hyprland session in [hyprland.nix](nix/modules/nixos/hyprland.nix). |
| macOS, Apple Silicon | The shared part of the two Macs is in [modules/darwin](nix/modules/darwin/default.nix), the differences are in [hosts/mac](nix/hosts/mac/default.nix) and [hosts/mac-work](nix/hosts/mac-work/default.nix). A file in `hosts` extends the shared file with the same name. Note that the login is `lostimagin4tion` on the personal Mac and `lostimagination` on Linux. |
| Home configs | The [Dotter paths](.dotter/global.toml) are shared, and the profiles for the [personal Mac](.dotter/mac.toml), [work Mac](.dotter/mac-work.toml) and [NixOS](.dotter/nixos.toml) select packages. When adding a config, check both the path and that the package is enabled in the right profile. |

## Check and apply

Run commands from the root. Choose checks based on the files you changed.
When a flake is built from Git, new files are visible only after they are added to the index.
Add the sources you need one by one, without secrets, caches or `result` links.

To check the flake, run `nix flake check ./nix --all-systems --no-build --no-update-lock-file`.
This command checks that the configuration evaluates. Check the build and the apps
separately on each target OS.

| Target | Command without activation | Apply on the target machine |
| --- | --- | --- |
| NixOS | `./nix/switch.sh nixos build --no-link` | `./nix/switch.sh nixos switch` |
| Personal Mac | `./nix/switch.sh mac build` | `./nix/switch.sh mac switch` |
| Work Mac | `./nix/switch.sh mac-work build` | Use the machine's extended flake if it is set up. |
| Dotter on any machine | `dotter -l .dotter/<profile>.toml --dry-run` | `dotter -l .dotter/<profile>.toml` |

Without an action, `nix/switch.sh` runs `switch`. On NixOS, `test` **activates**
the generation until the next reboot, and `boot` prepares the next boot. Rolling back
a generation does not restore home files. See [update and roll back](nix/README.md#update-and-roll-back).

- For documentation, check the links and `git diff --check`. For scripts, use
  `bash -n`, `sh -n` or `fish -n`, depending on the interpreter.
- Run [Dotter](.dotter/README.md) as a regular user. Before the first
  deployment, back up the existing settings. On a conflict, compare the files and
  check for partially created links. `undeploy` removes every link in the
  current cache. Keep the cache and `.dotter/local.toml` out of Git.
- Symlinks point into the working tree. Changing a linked file can affect
  the session immediately. Reloading the config in the app is usually enough.
  Do not install packages or run a system `switch` just for a README edit.

## Shared environment

- [Ghostty](ghostty/README.md) and [Starship](starship/README.md) are shared by all machines.
  The theme is Catppuccin Mocha, the font is RobotoMono Nerd Font. On a Mac, check for
  overrides in `~/Library/Application Support/com.mitchellh.ghostty/`.
- On NixOS, Fish and Starship are configured through Nix. On the Macs, [Fish](fish/README.md)
  gets Starship through `conf.d/dotfiles-common.fish`. Machine differences are
  in `mac.fish` and `mac-work.fish` and load after it. Leave the user's own
  `config.fish` in place. Nix already initializes `plugin-git` through `__git.init`
  on both OSes. The login shell on a Mac is chosen separately with `chsh`.
- [VS Code](vscode/README.md) is installed through Nix. Dotter links the shared
  `settings.json` and `snippets/` on the personal machines, and key bindings from `keybindings.<profile>.json`.
  On the work Mac, settings and snippets are local, and `settings.mac-work.json` is copied
  only on the first run. Workspace Trust is disabled on purpose.
  Keep credentials, history, caches, personal SDK paths and Git authorship local.
- [Zen](zen/README.md) takes `userChrome.css` and `user.js` from the repository. Change the settings listed
  in `user.js` in the file, because Zen applies it over the settings window at every start.
  Zen names profile directories randomly, so each machine has its own `zen-<profile>` package
  with the full path. On NixOS the profile is created by hand at `~/.config/zen/nixos`.
  Linux gets Zen from the community `zen-browser` input. It is imported with `flake = false`,
  so do not add its Home Manager module. Before updating it, review the changes in its code.
  Mozilla Sync handles bookmarks, history and the extension list, and Bitwarden handles passwords.
- The [Dotter hook](.dotter/post_deploy.sh) checks all three VS Code links
  on the personal machines and the key bindings on the work Mac.
  The [installer](vscode/install-extensions.sh) uses the `code` CLI to add
  missing extensions from the [shared list](vscode/extensions.txt). The work Mac also uses
  `extensions.mac-work.txt`. Removing a line from a list
  leaves the installed extension in place.
- Keep internal tools and settings for the work Mac in a separate repository.
  It extends the `mac-work` output, so keep the name of that output.
- To test the deployment of each Dotter profile, set a separate temporary
  `HOME`, `XDG_CONFIG_HOME`, `--cache-file` and `--cache-directory`. Put a fake
  `code` command in `PATH` that prints the extensions from the profile's lists
  for `--list-extensions`. This lets you check the links and `undeploy`
  without installing extensions into the live editor.

## Workstation

- The machine boots through [systemd-boot](nix/hosts/nixos/boot.nix) with a 30-second timeout
  and a limit of 20 generations. Windows on a separate SSD boots through
  [windows-esp.nix](nix/hosts/nixos/windows-esp.nix) with `HD1b`. Keep this
  binding and do not bring back the removed dual boot guide.
  [hardware-configuration.nix](nix/hosts/nixos/hardware-configuration.nix)
  is generated for specific disks. The NVIDIA driver and container toolkit
  are set in [nvidia.nix](nix/hosts/nixos/nvidia.nix).
- For AmneziaVPN on Linux, `programs.nix` has a gateway key fix
  for nixpkgs#474746. Before removing it, check the connection with the new build.
- SDDM offers KDE Plasma and [Hyprland through UWSM](hypr/README.md).
  Hyprland uses Lua. The portal path comes from [hyprland.nix](nix/modules/nixos/hyprland.nix).
  Waybar, SwayNC, Hyprpaper and Hypridle are tied to the Hyprland session.
  [Waybar](waybar/README.md) opens [Wlogout](wlogout/README.md), and logging out
  goes through `uwsm stop`. Apps are launched with
  [Rofi](rofi/README.md). The [Wofi theme](wofi/README.md) is not enabled in Dotter.
- To check the syntax, use `Hyprland --verify-config -c "$HOME/.config/hypr/hyprland.lua"`
  after checking the Dotter link. In the session, check `hyprctl configerrors`,
  `hyprctl monitors all` and `systemctl --user status waybar swaync hyprpaper hypridle`.
  Check the MSI mode of 3840×2160 at 120 Hz with a scale of 5/3, sleep and DDC/CI
  on the physical PC. In Hyprland, the PC may go to sleep after 30 idle minutes even during computations.

### Keyboard

[keyd](nix/modules/nixos/keyboard.nix) remaps physical keys before KDE
and Hyprland process them. [bindings.lua](hypr/modules/bindings.lua)
already uses logical modifiers. The character layouts remain US/RU.

- Physical Alt corresponds to Command, Win to Option, and Ctrl stays Ctrl.
  By default, keyd sends Ctrl combinations for Alt and Alt combinations for Win.
  Holding Caps Lock gives Super, and a short press of up to 250 ms toggles caps lock.
- Alt+Space and Win+Shift switch the language. In KDE this is the logical Alt+Shift.
  For Hyprland, the keyd macro must release Shift before Alt.
  Also check that Alt+Tab and Alt+Shift+Tab do not switch the language.
- Win+Space opens search. In Hyprland, Caps Lock+Space opens Rofi and
  Caps Lock+T opens Ghostty. Alt+C/V send Ctrl+Insert and Shift+Insert.
  [nixos.ghostty](ghostty/nixos.ghostty) and the VS Code key bindings on Linux
  make them work with the system clipboard. Ctrl+C in the terminal interrupts a command.

## JupyterHub, SSH and GPU

- [JupyterHub](nix/hosts/nixos/README.md#jupyterhub) runs through systemd and listens
  only on `127.0.0.1:28473`. From a Mac, use an SSH tunnel without `sudo`.
  Check the workstation's current LAN address. On both Macs the key is called
  `~/.ssh/nixos-home-pc`, and each has its own pair. Dotter does not
  manage local SSH aliases.
- SSH accepts keys only. The private key is created on the client and stays there.
  Only the public `.pub` part goes into Nix. Do not store passwords, tokens
  or private keys in the repository, the Nix Store, command arguments or reports.
  When replacing a key, check the new login in a second session before removing the old one.
- The owner is described in `users.nix`. The `workstation.jupyterGuests` list in
  [hosts/nixos](nix/hosts/nixos/default.nix) sets the guests of this particular PC.
  The [Hub module](nix/modules/nixos/jupyterhub.nix)
  creates separate Linux accounts with `0700` home directories, and configures
  SSH and the list of users allowed into the Hub. The guest `esparshina` is in the `jupyter-guests` group.
  Over SSH from `192.168.1.0/24`, this group is allowed only a tunnel to the Hub,
  without a shell or SFTP. The owner keeps regular SSH access.
- In the browser, the Hub checks the system password separately through PAM. SystemdSpawner
  starts JupyterLab with the UID of the signed-in user. The terminal and notebooks
  run code as that user. Users share the PC's resources, including the RTX 5070 Ti.
  Preserve access to CUDA devices, `JUPYTER_PATH` and the paths to Nix libraries.
- Each user has their own kernels and environments. CUDA uses
  [Python 3.12, uv and ipykernel](nix/hosts/nixos/README.md#python-kernel-with-cuda).
  The `gpu-check` kernel in the owner's `~/notebooks/gpu-check` has been verified.
  Check GPU availability by running a computation in the selected kernel.
- Before changing the service, check for active servers and computations. Restarting
  the Hub can interrupt work. For diagnostics, use `systemctl status jupyterhub sshd`,
  `systemctl list-units 'jupyter-*-singleuser.service'`, `ss -ltn 'sport = :28473'`
  and `curl -fsS http://127.0.0.1:28473/hub/health`. The HTTP check confirms that
  the Hub is available. Check signing in, starting a kernel and connecting from a Mac separately.

## macOS

- On the first run of the [personal](nix/hosts/mac/README.md) or [work Mac](nix/hosts/mac-work/README.md), check what manages
  the Nix daemon and which user is signed in to the App Store. When the Xcode version changes
  on the personal Mac, repeat the import and check `xcode-select -p` and `xcrun --sdk macosx --show-sdk-path`.
- For interactive `sudo`, use Ghostty with Touch ID. The macOS
  App Management permission is granted to each terminal separately.
- To check whether a configuration is applied, compare the output
  of your profile's build command with `--print-out-paths` to `readlink /run/current-system`.
  After `switch`, check commands in a new Fish session with `type -a`.
  A terminal or VS Code window that is already open may keep the old paths.

### Choosing and replacing apps

- Prefer ready-made packages from the pinned `nixpkgs`. Before concluding
  that a package is not available on the Mac, check it in `darwinConfigurations.mac.pkgs`
  and try to build it for `aarch64-darwin`. Add only the programs and tools you need
  to the profile. Nix pulls in transitive dependencies.
- For exceptions, there are `brew-nix` and `brew-api`. They do not need Homebrew.
  Bruno, Podman Desktop and DBeaver come from there for the vendor signature, which
  the nixpkgs builds lack. The owner chose BetterDisplay from nixpkgs.
  The `workstation.macApps` option in the [shared module](nix/modules/darwin/applications.nix)
  installs only the `.app` bundles you need, without CLI wrappers or Microsoft AutoUpdate.
  The [personal profile](nix/hosts/mac/applications.nix) also uses it to add Xcode and Steam.
  The Steam ZIP contains a tar archive. `mas` installs PDFgear from the App Store.
- Spotify comes from the vendor's site. Despite the `latest` label, the version
  is set by the [`spotify-dmg` input in the lock file](nix/README.md#update-and-roll-back).
  `fixup` is disabled for Spotify and Zoom to preserve the vendor signature.
- Migrate apps one at a time. Compare the app identifier, signature and
  profile folder. For example, Telegram for macOS (`ru.keepcoder.Telegram`) and
  Telegram Desktop use different profiles. Back up the data, start the copy
  from `/Applications/NixApps` by its full path and check the old profile before
  removing the duplicate. Keep personal data outside the managed app directory.
- [AmneziaVPN](nix/hosts/mac/README.md#amneziavpn) is installed separately from the signed
  package `./nix#amneziavpn-installer`. The service is tied to `/Applications/AmneziaVPN.app`
  and is needed for VLESS, among other things. Keep it starting automatically. Before reinstalling
  or restarting the service, agree on the VPN interruption with the owner.

### Development tools

- For now, the owner prefers a shared environment without a `devShell`. To check
  [LLVM, OpenMP, X11 and Vulkan](nix/hosts/mac/README.md#development), build a small
  example in a new temporary directory. Compare the paths in `CMakeCache.txt` with the Nix Store.
  Do not change neighboring projects or their presets to check the profile.
- When shortening `PKG_CONFIG_PATH`, check `pkg-config --cflags --libs libpq`.
  Even for `--cflags`, `pkgconf` looks up dependencies from `Requires.private`.
- For Java, the owner chose `JAVA_HOME` without a system link to the JDK.
  Check `"$JAVA_HOME/bin/java" -version`. `/usr/libexec/java_home`
  may not see this installation.
- Vulkan and the shader tools on the personal Mac come from Nix. The old LunarG SDK
  has been removed from `/usr/local`. The `podman-mac-helper` service from
  [podman.nix](nix/hosts/mac/podman.nix) maintains the `/var/run/docker.sock` link. Nix extracts its binary
  from the installer inside Podman Desktop to preserve the Red Hat signature.
