#!/bin/sh
# GitHub Codespaces の dotfiles 機能から実行される
set -eu
script_dir="$(cd "$(dirname "$0")" && pwd)"
if command -v chezmoi >/dev/null 2>&1; then
  chezmoi=chezmoi
else
  bin_dir="$HOME/.local/bin"
  chezmoi="$bin_dir/chezmoi"
  if [ ! -x "$chezmoi" ]; then
    installer="$(curl -fsSL https://get.chezmoi.io)"
    sh -c "$installer" -- -b "$bin_dir"
  fi
fi
exec "$chezmoi" init --apply --source="$script_dir"
