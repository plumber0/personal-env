#!/usr/bin/env bash

set -euo pipefail

if ! command -v brew >/dev/null 2>&1; then
    echo "Homebrew is required to install Neovim."
    exit 1
fi

brew install neovim ripgrep

# Neovim automatically loads plugins under site/pack/*/start/.
plugin_root="${XDG_DATA_HOME:-$HOME/.local/share}/nvim/site/pack/plugins/start"
mkdir -p "$plugin_root"

if [[ ! -d "$plugin_root/plenary.nvim" ]]; then
    git clone --depth=1 https://github.com/nvim-lua/plenary.nvim.git "$plugin_root/plenary.nvim"
fi
if [[ ! -d "$plugin_root/telescope.nvim" ]]; then
    git clone --depth=1 --branch 0.1.8 https://github.com/nvim-telescope/telescope.nvim.git "$plugin_root/telescope.nvim"
fi

# Remove the old file picker only after its replacement is installed.
rm -rf "$plugin_root/ctrlp"
