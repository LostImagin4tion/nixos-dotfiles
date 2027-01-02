# Zen

[userChrome.css](userChrome.css) sets the size of tabs and folder icons in the sidebar.
The font size in it works only on macOS. A folder with its own icon shows that icon
instead of the folder shape. [user.js](user.js) holds the browser settings,
because Mozilla Sync carries only some of them between machines.

| Machine | Package | Linked files |
| --- | --- | --- |
| Personal Mac | `zen-mac` | `userChrome.css`, the settings are set by hand |
| NixOS | `zen-nixos` | `userChrome.css` and `user.js` |

Quit and reopen Zen after every change. `user.js` overrides the settings window at every start.
If a Zen update breaks the sidebar, set
`toolkit.legacyUserProfileCustomizations.stylesheets` to `false`.

On the Macs, a policy in [applications.nix](../nix/modules/darwin/applications.nix) turns off Zen's own updater,
so the settings say that an organization manages the browser. To get a new version,
[update the app catalog](../nix/README.md#update-and-roll-back).

## First launch on NixOS

[zen.nix](../nix/modules/nixos/zen.nix) installs the browser as `zen-beta` and makes it the default.
Create the profile at a fixed path before opening Zen, then [run Dotter](../.dotter/README.md).

```sh
zen-beta -CreateProfile "nixos $HOME/.config/zen/nixos"
dotter -l .dotter/nixos.toml
```

Open Zen, sign in to the Mozilla account and then to the Bitwarden extension.
If Zen was opened earlier, choose the `nixos` profile as the default in `about:profiles`.
If links still open in another browser, make Zen the default in its settings.

## Sync spaces and folders

Sync for spaces is off by default. In the Zen settings on the machine that already has the folders,
open **Sync Settings…** and turn on **Spaces**. The other machines pick up this choice at the next sync.

- Spaces, folders and pinned tabs are synced. **Include unpinned tabs** adds the regular tabs.
- A tab or folder deleted on one machine is deleted on all of them.
- For a tab in a folder, Zen syncs its pinned address, not the page that is open in it now.

## Add another machine

By default, Zen gives each profile directory a random name, so the link path differs between machines.

1. Open `about:support` in Zen and copy the profile directory path.
2. In [global.toml](../.dotter/global.toml), add a `zen-<profile>` package that links
   `zen/userChrome.css` to `chrome/userChrome.css` in that directory.
   To share the settings too, link `zen/user.js` to `user.js`.
   Without it, set `toolkit.legacyUserProfileCustomizations.stylesheets` to `true` in `about:config`.
3. Add the package to `.dotter/<profile>.toml`.
4. If these files already exist there, move them away before running Dotter.

Do the same if you create a new Zen profile.
