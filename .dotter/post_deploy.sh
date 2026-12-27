#!/bin/sh
# Dotter renders this file as a template before running it from the repository root.
set -eu

user_dir="$HOME/Library/Application Support/Code/User"
if [ '{{dotter.packages.vscode-mac}}' = true ]; then
    profile=mac
    extensions=personal
elif [ '{{dotter.packages.vscode-nixos}}' = true ]; then
    profile=nixos
    extensions=personal
    user_dir="$HOME/.config/Code/User"
elif [ '{{dotter.packages.vscode-mac-work}}' = true ]; then
    profile=mac-work
    extensions=mac-work
else
    exit 0
fi

linked() {
    [ "$user_dir/$1" -ef "vscode/$2" ] && return
    # Dotter also runs the hook after a partial deployment.
    echo "VS Code: $1 is not linked, skipping extensions." >&2
    exit 1
}

linked keybindings.json "keybindings.$profile.json"
if [ "$profile" = mac-work ]; then
    # Settings on the work Mac stay local. Only seed a missing file.
    settings="$user_dir/settings.json"
    if ! [ -e "$settings" ] && ! [ -L "$settings" ]; then
        (umask 077 && cp vscode/settings.mac-work.json "$settings")
    fi
else
    linked settings.json settings.json
    linked snippets snippets
fi

exec ./vscode/install-extensions.sh "$extensions"
