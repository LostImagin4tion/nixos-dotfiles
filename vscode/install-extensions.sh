#!/usr/bin/env bash
set -euo pipefail

if ! command -v code >/dev/null; then
    echo "VS Code CLI not found. Install VS Code and add code to PATH." >&2
    exit 1
fi

list=${1:-"$(dirname "$0")/extensions.txt"}
installed=$(code --list-extensions)
pending=()
while IFS= read -r id || [[ -n "$id" ]]; do
    id=${id%$'\r'}
    [[ -z "$id" || "$id" == \#* ]] && continue
    if [[ ! "$id" =~ ^[a-zA-Z0-9_][a-zA-Z0-9_-]*\.[a-zA-Z0-9_][a-zA-Z0-9_-]*$ ]]; then
        echo "Invalid VS Code extension ID: $id" >&2
        exit 1
    fi
    if ! grep -Fxiq -e "$id" <<< "$installed"; then
        pending+=(--install-extension "$id")
    fi
done < "$list"

if (( ${#pending[@]} )); then
    code "${pending[@]}"
fi
