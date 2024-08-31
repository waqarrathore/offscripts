#!/usr/bin/env bash
######################################################
# this script uses apt-offline to use a sig file     #
# generated on a offline host to pull a repo update  #
# from the internet for an offline debian based host #
# IMPORTANT!                                         #
# this script needs to be executed on the            #
# online/internet conneced host                      #
######################################################
# variable for creating date based file/folder names
now=$(date +"%d%m%Y")
# remove previous files
sudo rm -rf /opt/offline-updates/update/update_*
# create a folder for the update files and deb folder for the updates
sudo mkdir -p /opt/offline-updates/update/update_$((now))/deb
sudo chown -R ospuser:ospuser /opt
sudo chown -R ospuser:ospuser /opt/offline-update
sudo chown -R ospuser:ospuser /opt/offline-update/update_$((now))
sudo chown -R ospuser:ospuser /opt/offline-update/update_$((now))/deb
# copy the sig file from the offline host from a default sig file folder into the actual directory
sudo cp "$HOME"/offsigfiles/update_$((now)).sig /opt/offline-updates/update/update_$((now))/
sudo chown -R ospuser:ospuser /opt/offline-update/update_$((now))/update_$((now)).sig
# execute the apt-offline command to pull updates in the deb folder
sudo apt-offline get -d /opt/offline-updates/update/update_$((now))/deb /opt/offline-updates/update/update_$((now))/update_$((now)).sig
sudo chown -R ospuser:ospuser /opt/offline-update/update_$((now))/deb/*
echo 'copy the deb folder into the offline host folder structure and execute the 03-off-imp-repo.sh on the offline host'
#scp -r /opt/offline-updates/update/update_$((now))/deb svc_mgmt@192.168.70.191:/opt/offline-updates/update/update_$((now))/
