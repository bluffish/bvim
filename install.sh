#!/usr/bin/env bash

set -euo pipefail

config_dir="${XDG_CONFIG_HOME:-$HOME/.config}"
target="$config_dir/nvim"
repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$config_dir"

if [[ -L "$target" ]] && [[ "$(readlink -f "$target")" == "$repo_dir" ]]; then
  printf 'bvim is already installed at %s\n' "$target"
  exit 0
fi

if [[ -e "$target" || -L "$target" ]]; then
  backup="${target}.backup.$(date +%Y%m%d-%H%M%S)"
  mv "$target" "$backup"
  printf 'Backed up the existing Neovim config to %s\n' "$backup"
fi

ln -s "$repo_dir" "$target"
printf 'Linked %s to %s\n' "$target" "$repo_dir"
printf 'Start Neovim to install plugins.\n'
