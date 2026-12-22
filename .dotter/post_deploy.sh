#!/bin/sh
set -eu

if [ '{{dotter.packages.vscode-linux}}' = true ]; then
    user_dir="$HOME/.config/Code/User"
    bindings=keybindings.json
elif [ '{{dotter.packages.vscode-macos}}' = true ]; then
    user_dir="$HOME/Library/Application Support/Code/User"
    bindings=keybindings.macos.json
else
    exit 0
fi

# Dotter also runs the hook after a partial deployment.
if ! [ "$user_dir/settings.json" -ef vscode/settings.json ] ||
   ! [ "$user_dir/keybindings.json" -ef "vscode/$bindings" ] ||
   ! [ "$user_dir/snippets" -ef vscode/snippets ]; then
    echo "VS Code: incomplete deployment, skipping extensions." >&2
    exit 1
fi

exec ./vscode/install-extensions.sh
