#!/bin/sh

echo "Setting up zsh and bash\n"
echo "======================="

# installing deps
sudo emerge app-shells/starship app-shells/zsh app-shells/zsh-completions app-shells/gentoo-zsh-completions

# changing default shell to zsh
sudo chsh -s /bin/zsh

# creating symlinks for root user
sudo mkdir -p /root/.config/
sudo ln -sf "${HOME}/.bashrc" /root/.bashrc
sudo ln -sf "${HOME}/.zshrc" /root/.zshrc
sudo ln -sf "${HOME}/.config/starship.toml" /root/.config/starship.toml
