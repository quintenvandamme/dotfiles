#!/bin/sh

POKEMON_COLORSCRIPTS_DIR="/tmp/pokemon-colorscripts"


echo "Setting up fastfetch\n"
echo "===================="

sudo emerge app-misc/fastfetch

git clone https://gitlab.com/phoneybadger/pokemon-colorscripts.git --depth=1 "${POKEMON_COLORSCRIPTS_DIR}"

cd "${POKEMON_COLORSCRIPTS_DIR}"
sudo ./install.sh

sudo rm -rf "${POKEMON_COLORSCRIPTS_DIR}"
