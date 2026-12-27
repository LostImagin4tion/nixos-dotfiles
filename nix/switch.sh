#!/usr/bin/env bash
set -euo pipefail

flake_dir=$(dirname -- "$(realpath -- "$0")")
profile=${1-}
action=${2-switch}
shift "$(( $# < 2 ? $# : 2 ))"

case "$profile:$action" in
  mac:switch|mac-work:switch)
    exec sudo darwin-rebuild switch --flake "$flake_dir#$profile" "$@"
    ;;
  mac:build|mac-work:build)
    exec nix build --no-link "$flake_dir#darwinConfigurations.$profile.system" "$@"
    ;;
  nixos:build|nixos:dry-build)
    exec nixos-rebuild "$action" --flake "$flake_dir#$profile" "$@"
    ;;
  nixos:test|nixos:switch|nixos:boot)
    exec nixos-rebuild "$action" --flake "$flake_dir#$profile" --sudo "$@"
    ;;
  *)
    echo "Usage: $0 mac|mac-work [switch|build] [options...]" >&2
    echo "       $0 nixos [switch|build|dry-build|test|boot] [options...]" >&2
    exit 2
    ;;
esac
