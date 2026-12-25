#!/usr/bin/env bash
set -euo pipefail

script_dir=$(dirname -- "$(realpath -- "$0")")
flake_dir=$(dirname -- "$script_dir")
action=${1:-switch}
if (( $# )); then shift; fi

case "$action" in
  build|dry-build) ;;
  test|switch|boot) set -- --sudo "$@" ;;
  *) echo "Usage: $0 [build|dry-build|test|switch|boot] [rebuild options...]" >&2; exit 2 ;;
esac

exec nixos-rebuild "$action" --flake "$flake_dir#nixos-lostimagination" "$@"
