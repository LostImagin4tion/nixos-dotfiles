#!/usr/bin/env bash
# Usage: install-extensions.sh [personal|mac-work]
set -euo pipefail

if ! command -v code >/dev/null; then
    echo "VS Code CLI not found. Install VS Code and add code to PATH." >&2
    exit 1
fi

dir=$(dirname -- "$0")
lists=("$dir/extensions.txt")
for name in "$@"; do
    lists+=("$dir/extensions.$name.txt")
done

installed=$(code --list-extensions)
pending=()
for list in "${lists[@]}"; do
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
done

if (( ${#pending[@]} )); then
    code "${pending[@]}"
fi
