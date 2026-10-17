#!/bin/sh

HOME_CONFIG_DIR="${HOME}/.config"
ROOT_CONFIG_DIR="/root/.config"

echo "Installing extra software\n"
echo "========================="

sudo emerge sys-apps/eza app-editors/helix app-misc/tmux

sudo mkdir -p "${ROOT_CONFIG_DIR}"

echo "Setting up tmux\n"
echo "==============="

# creating symlink for root user
sudo ln -sf "${HOME_CONFIG_DIR}/tmux" "${ROOT_CONFIG_DIR}/tmux"

echo "Setting up nano\n"
echo "==============="

# creating symlink for root user
sudo ln -sf "${HOME}/.nanorc" /root/.nanorc

echo "Setting up helix\n"
echo "================"

# creating symlink for root user
sudo ln -sf "${HOME_CONFIG_DIR}/helix" "${ROOT_CONFIG_DIR}/helix"

echo "Setting up lsd\n"
echo "=============="

# creating symlink for root user
sudo ln -sf "${HOME_CONFIG_DIR}/lsd" "${ROOT_CONFIG_DIR}/lsd"
