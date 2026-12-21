#!/usr/bin/env bash
set -euo pipefail

root=$(dirname -- "$(dirname -- "$(realpath -- "$0")")")
action=${1:-switch}
if (( $# )); then shift; fi

case "$action" in
  build|dry-build) ;;
  test|switch|boot) set -- --sudo "$@" ;;
  *) echo "Usage: $0 [build|dry-build|test|switch|boot] [rebuild options...]" >&2; exit 2 ;;
esac

exec nixos-rebuild "$action" --flake "$root#nixos-lostimagination" "$@"
