#!/usr/bin/env bash
set -euo pipefail

script_dir=$(dirname -- "$(realpath -- "$0")")
flake_dir=$(dirname -- "$script_dir")
action=${1-switch}
if (( $# )); then shift; fi

case "$action" in
  switch) exec sudo darwin-rebuild switch --flake "$flake_dir#mac" "$@" ;;
  build) exec nix build --no-link "$flake_dir#darwinConfigurations.mac.system" "$@" ;;
  *) echo "Usage: $0 [switch|build] [options...]" >&2; exit 2 ;;
esac
