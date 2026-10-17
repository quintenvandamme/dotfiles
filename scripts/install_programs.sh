#!/bin/sh

ROOT_DIR=$(dirname $PWD)
PROGRAMS_DIR="${ROOT_DIR}/programs"

sudo ln -sf "${PROGRAMS_DIR}/appimage-update" "/usr/bin/appimage-update"
