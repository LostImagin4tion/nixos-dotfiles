#!/bin/sh
set -eu

if [ '{{dotter.packages.vscode-linux}}' = true ]; then
    user_dir="$HOME/.config/Code/User"
elif [ '{{dotter.packages.vscode-macos}}' = true ]; then
    user_dir="$HOME/Library/Application Support/Code/User"
else
    exit 0
fi

# Dotter also runs the hook after a partial deployment.
for entry in settings.json keybindings.json snippets; do
    if ! [ "$user_dir/$entry" -ef "vscode/$entry" ]; then
        echo "VS Code: incomplete deployment, skipping extensions." >&2
        exit 1
    fi
done

exec ./vscode/install-extensions.sh
