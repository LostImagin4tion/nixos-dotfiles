#!/usr/bin/env bash
set -euo pipefail

script_dir=$(dirname -- "$(realpath -- "$0")")
exec sudo nixos-rebuild "${1:-switch}" -I "nixos-config=$script_dir/configuration.nix"
