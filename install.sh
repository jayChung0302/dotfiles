#!/bin/bash

# ==========================
# Dotfiles Install Script
# ==========================

DOTFILES="$HOME/.dotfiles"

echo "Installing dotfiles..."

# 색상
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

link_file() {
    local src=$1
    local dst=$2

    if [ -L "$dst" ]; then
        rm "$dst"
        echo -e "${YELLOW}Removed old symlink:${NC} $dst"
    elif [ -e "$dst" ]; then
        mv "$dst" "${dst}.backup"
        echo -e "${YELLOW}Backed up:${NC} $dst -> ${dst}.backup"
    fi

    ln -s "$src" "$dst"
    echo -e "${GREEN}Linked:${NC} $src -> $dst"
}

# nvim
echo ""
echo "==> Neovim"
mkdir -p "$HOME/.config"
link_file "$DOTFILES/nvim" "$HOME/.config/nvim"

# tmux
echo ""
echo "==> tmux"
link_file "$DOTFILES/tmux/tmux.conf" "$HOME/.tmux.conf"

# 완료
echo ""
echo -e "${GREEN}Done!${NC}"
echo ""
echo "Next steps:"
echo "  1. Restart terminal or run: source ~/.zshrc"
echo "  2. Open nvim and run: :Lazy sync"
echo "  3. Reload tmux: tmux source ~/.tmux.conf"
