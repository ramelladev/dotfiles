#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OS="$(uname -s)"

mkdir -p ~/.config/vim ~/.config/tmux ~/.config/mise
ln -sf  "$SCRIPT_DIR/vim/vimrc"      ~/.config/vim/vimrc
ln -sfn "$SCRIPT_DIR/shells/bash"    ~/.config/bash
ln -sf  "$SCRIPT_DIR/shells/bashrc"  ~/.bashrc
ln -sf  "$SCRIPT_DIR/shells/bashrc"  ~/.bash_profile
ln -sf  "$SCRIPT_DIR/tmux/tmux.conf" ~/.config/tmux/tmux.conf
ln -sf  "$SCRIPT_DIR/mise/mise.toml" ~/.config/mise/mise.toml

if command -v mise > /dev/null then;
  mise install
fi
