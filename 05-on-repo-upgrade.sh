#!/usr/bin/env bash
####################################################
# this script uses apt-offline to generate         #
# the upgrade apt repos files for a offline        #
# debian based host                                #
# IMPORTANT!                                       #
# this script needs to be executed on the online   #
####################################################
# creates variable to generate date based file/folder names
now=$(date +"%d%m%Y")
# remove old files/folders
sudo rm -rf /opt/offline-update/upgrade/upgrade_*
# create a folder structure to store the upgraded files
sudo mkdir -p /opt/offline-update/upgrade/upgrade_$((now))/deb
sudo chown -R ospuser:ospuser /opt
sudo chown -R ospuser:ospuser /opt/offline-update
sudo chown -R ospuser:ospuser /opt/offline-update/upgrade/
sudo chown -R ospuser:ospuser /opt/offline-update/upgrade/upgrade_$((now))/
sudo chown -R ospuser:ospuser /opt/offline-update/upgrade/upgrade_$((now))/deb
# copy the upgrade sig file from the offline host from 
# a staging folder on the online host called offsigfiles
sudo cp "$HOME"/offsigfiles/upgrade_$((now)).sig /opt/offline-update/upgrade/upgrade_$((now))/
sudo apt-offline get -d /opt/offline-update/upgrade/upgrade_$((now))/deb /opt/offline-update/upgrade/upgrade_$((now))/upgrade_$((now)).sig
sudo chown -R ospuser:ospuser /opt/offline-update/upgrade/upgrade_$((now))/deb/*
echo 'copy the deb folder onto the offline host into the same folder structure on the offline host.'
echo 'then execute the 06-off-upgrade.sh to upgrade the offline host'

#scp -r /opt/offline-updates/upgrade/upgrade_$((now))/deb svc_mgmt@192.168.70.191:/opt/offline-updates/upgrade/upgrade_$((now))/
