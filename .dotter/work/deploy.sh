#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname -- "$0")/../.."
# Override Dotter's default personal hook even when the work profile has none.
dotter -g .dotter/work/global.toml -l .dotter/work/macos-work.toml \
  --cache-file .dotter/work/cache.toml \
  --cache-directory .dotter/work/cache \
  --post-deploy .dotter/work/post_deploy.sh "$@"

case "$*" in
    ""|deploy) ;;
    *) exit 0 ;;
esac

settings="$HOME/Library/Application Support/Code/User/settings.json"
if [[ ! -e "$settings" && ! -L "$settings" ]]; then
    (umask 077; cp -n vscode/work/settings.json "$settings")
fi
exec ./vscode/install-extensions.sh vscode/work/extensions.txt
