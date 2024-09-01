#!/usr/bin/env bash
now=$(date +"%d%m%Y")
sudo apt-offline install /opt/offline-updates/upgrade/upgrade_$((now))/deb
sudo apt-get upgrade -y
