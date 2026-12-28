# Zen

[userChrome.css](userChrome.css) sets the size of tabs and folder icons in the sidebar.
Dotter links it into the Zen profile on the personal Mac.

After the first [deployment](../.dotter/README.md), set
`toolkit.legacyUserProfileCustomizations.stylesheets` to `true` in `about:config`.
Quit and reopen Zen after every change to the file. If a Zen update breaks the sidebar,
set the option back to `false`.

## Add another machine

Zen gives each profile directory a random name, so the link path differs between machines.

1. Open `about:support` in Zen and copy the profile directory path.
2. In [global.toml](../.dotter/global.toml), add a `zen-<profile>` package that links
   `zen/userChrome.css` to `chrome/userChrome.css` in that directory.
3. Add the package to `.dotter/<profile>.toml`.
4. If `chrome/userChrome.css` already exists there, move it away before running Dotter.

Do the same if you create a new Zen profile.
