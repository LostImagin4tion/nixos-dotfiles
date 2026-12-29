// Zen applies these values at every start, so change them here, not in the settings window.
// Mozilla Sync carries only some of them between machines.

// Load userChrome.css.
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);

// Bitwarden stores the passwords.
user_pref("signon.rememberSignons", false);

// Pinned tabs and tabs in folders follow links and new addresses in place.
user_pref("zen.tabs.open-pinned-in-new-tab", false);
user_pref("zen.glance.open-essential-external-links", false);

// Duplicates and links opened from a tab in a folder stay in that folder.
user_pref("zen.folders.owned-tabs-in-folder", true);

// The close shortcut unloads a pinned tab and keeps it in its folder.
user_pref("zen.pinned-tab-manager.close-shortcut-behavior", "unload-switch");
user_pref("zen.tabs.select-recently-used-on-close", false);

// Open links from other apps next to the current tab. Links opened in a new tab stay in the background.
user_pref("browser.link.open_newwindow.override.external", 7);
user_pref("browser.tabs.loadInBackground", true);

// Restore the previous session.
user_pref("zen.workspaces.continue-where-left-off", true);

// Sidebar.
user_pref("zen.tabs.show-newtab-vertical", false);
user_pref("zen.view.show-newtab-button-top", false);
user_pref("zen.view.show-scroll-to-selected-tab", false);
user_pref("zen.workspaces.hide-default-container-indicator", false);
