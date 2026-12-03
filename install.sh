#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OS="$(uname -s)"

# --- Symlinks (same on both platforms) ---
mkdir -p ~/.config/vim ~/.config/tmux
ln -sf  "$SCRIPT_DIR/vim/vimrc"      ~/.config/vim/vimrc
ln -sfn "$SCRIPT_DIR/shells/bash"    ~/.config/bash
ln -sf  "$SCRIPT_DIR/shells/bashrc"  ~/.bashrc
ln -sf  "$SCRIPT_DIR/shells/bashrc"  ~/.bash_profile
ln -sf  "$SCRIPT_DIR/tmux/tmux.conf" ~/.config/tmux/tmux.conf
#curl -sS https://starship.rs/install.sh | sh -s -- -y >/dev/null 2>&1
