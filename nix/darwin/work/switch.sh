#!/usr/bin/env bash
set -euo pipefail

script_dir=$(dirname -- "$(realpath -- "$0")")
flake_dir=$(dirname -- "$(dirname -- "$script_dir")")
action=${1-switch}
if (( $# )); then shift; fi

case "$action" in
  switch) exec sudo darwin-rebuild switch --flake "$flake_dir#mac-work" "$@" ;;
  build) exec nix build --no-link "$flake_dir#darwinConfigurations.mac-work.system" "$@" ;;
  *) echo "Usage: $0 [switch|build] [options...]" >&2; exit 2 ;;
esac
