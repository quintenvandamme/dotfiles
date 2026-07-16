#!/bin/sh

IP_NAS="192.168.1.240"
MNT_PATH_NAS="/mnt/opslag"

echo "Creating nfs share for NAS\n"
echo "=========================="

sudo mkdir -p ${MNT_PATH_NAS}
echo "${IP_TRUENAS}:${MNT_PATH_NAS}/opslag/quinten ${MNT_PATH_NAS} nfs nofail,x-systemd.automount,x-systemd.device-timeout=10s" >> /etc/fstab

echo "Setting up symlinks for nfs share\n"
echo "================================="

sudo ln -s "${MNT_PATH_NAS}/Documenten" "${HOME}/Documenten"
sudo ln -s "${MNT_PATH_NAS}/Afbeeldingen" "${HOME}/Afbeeldingen"
sudo ln -s "${MNT_PATH_NAS}/Notes" "${HOME}/Notes"
