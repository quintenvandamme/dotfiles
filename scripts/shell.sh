#!/bin/sh

echo "Setting up zsh and bash\n"
echo "======================="

# installing deps
sudo emerge app-shells/starship app-shells/zsh app-shells/zsh-completions app-shells/gentoo-zsh-completions fish

# changing default shell to fish
sudo chsh -s /bin/fish
#sudo su -c "chsh -s /bin/fish" # set fish as the root user shell

# creating symlinks for root user
sudo mkdir -p /root/.config/
sudo rm -rf /root/.config/fish # remove fish dir if exists

sudo ln -sf "${HOME}/.bashrc" /root/.bashrc
sudo ln -sf "${HOME}/.zshrc" /root/.zshrc
sudo ln -sf "${HOME}/.config/starship.toml" /root/.config/starship.toml
sudo ln -sf "${HOME}/.config/fish" /root/.config/fish
