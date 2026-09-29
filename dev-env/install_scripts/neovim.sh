#!/usr/bin/env bash

set -euo pipefail

if ! command -v brew >/dev/null 2>&1; then
    echo "Homebrew is required to install Neovim."
    exit 1
fi

brew install neovim

# Neovim's built-in package loader picks up plugins under site/pack/*/start/.
plugin_dir="${XDG_DATA_HOME:-$HOME/.local/share}/nvim/site/pack/plugins/start/ctrlp"
if [[ ! -d "$plugin_dir" ]]; then
    mkdir -p "$(dirname "$plugin_dir")"
    git clone --depth=1 https://github.com/ctrlpvim/ctrlp.vim.git "$plugin_dir"
fi
