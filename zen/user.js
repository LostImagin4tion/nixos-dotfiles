// Zen applies these values at every start, so change them here, not in the settings window.
// Mozilla Sync carries only some of them between machines.

// Load userChrome.css.
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);

// Bitwarden stores the passwords.
user_pref("signon.rememberSignons", false);

// Pinned tabs and tabs in folders follow links and new addresses in place.
user_pref("zen.tabs.open-pinned-in-new-tab", false);

// Duplicates and links opened from a tab in a folder stay in that folder.
user_pref("zen.folders.owned-tabs-in-folder", true);

// The close shortcut closes pinned tabs and tabs in folders for good.
user_pref("zen.pinned-tab-manager.close-shortcut-behavior", "close");
user_pref("zen.tabs.select-recently-used-on-close", false);

// Open links from other apps next to the current tab. Links opened in a new tab stay in the background.
user_pref("browser.link.open_newwindow.override.external", 7);
user_pref("browser.tabs.loadInBackground", true);

// Restore the previous session.
user_pref("zen.workspaces.continue-where-left-off", true);

// Do not open links and searches in Glance.
user_pref("zen.glance.activation-modifiers", "none");
user_pref("zen.glance.enable-contextmenu-search", false);
user_pref("zen.glance.open-essential-external-links", false);

// Clicking the search bar opens it in full size, as for a new tab.
user_pref("zen.urlbar.behavior", "float");
user_pref("browser.search.suggest.enabled.private", true);

// Turn off Zen shortcuts that work in other apps.
user_pref("zen.keyboard.global-shortcuts.enabled", false);

// Do not offer to translate pages in Russian.
user_pref("browser.translations.neverTranslateLanguages", "ru");

// Hide the bookmarks bar.
user_pref("browser.toolbars.bookmarks.visibility", "never");

// Sidebar.
user_pref("zen.tabs.show-newtab-vertical", false);
user_pref("zen.view.show-newtab-button-top", false);
user_pref("zen.view.show-scroll-to-selected-tab", false);
user_pref("zen.workspaces.hide-default-container-indicator", false);
