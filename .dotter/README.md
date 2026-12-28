# Dotter

Dotter links files in this repository to the home directory. [global.toml](global.toml)
describes packages and link paths, and the profile file selects the packages it needs.

| Machine | Profile |
| --- | --- |
| Personal Mac | [mac.toml](mac.toml) |
| Work Mac | [mac-work.toml](mac-work.toml) |
| NixOS | [nixos.toml](nixos.toml) |

A package without a suffix is shared, for example `ghostty`. Machine differences live in
a package with the profile name, for example `ghostty-nixos` or `fish-mac-work`.

## Apply

Run from the repository root without `sudo`. Replace `mac` with your profile.

```sh
dotter -l .dotter/mac.toml --dry-run
dotter -l .dotter/mac.toml
```

Before the first run, [back up your local VS Code settings](../vscode/README.md)
and check `code --version`. If `--dry-run` reports a conflict, compare the files
before applying. Dotter may skip an occupied path and still create the other links.

After deployment, the [hook](post_deploy.sh) checks the VS Code links and installs
missing extensions. On the work Mac it also copies the starter settings if there are none.
After editing a file that is already linked, just reload the configuration in the app.
After adding a file to `hypr`, `waybar`, `rofi` or `wlogout`, run Dotter again.

## Roll back

Remove the links before moving the repository. `undeploy` affects the entire current
Dotter cache. Local settings and installed extensions are kept.

```sh
dotter -l .dotter/mac.toml --dry-run undeploy
dotter -l .dotter/mac.toml undeploy
```
