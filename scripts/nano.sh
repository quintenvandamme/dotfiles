#!/bin/sh

echo "Setting up nano\n"
echo "======================="

# creating symlink for root user
sudo ln -sf "${HOME}/.nanorc" /root/.nanorc
