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
rm -rf /opt/offline-update/update/update_*
# create a folder for the update files and deb folder for the updates
mkdir -p /opt/offline-update/update/update_$now/
# copy the sig file from the offline host from a default sig file folder into the actual directory
cp /home/svc_mgmt/offsigfiles/cache_update_$now.sig /opt/offline-update/update/update_$now/
# execute the apt-offline command to pull updates in the deb folder
<<<<<<< HEAD:02-on-repo-update.sh
sudo apt-offline get -d /opt/offline-update/update/update_$now/deb /opt/offline-update/update/update_$now/update_$now.sig
sudo chown -R ospuser:ospuser /opt/offline-update/update/update_$now/deb/*
=======
apt-offline get /opt/offline-update/update/update_$now/cache_update_$now.sig --bundle /opt/offline-update/update/update_$now/cache.zip
>>>>>>> ca26d14 (configured for a 2 pass upgrade - kernel fix):02a-on-repo-update.sh
echo 'copy the deb folder into the offline host folder structure and execute the 03-off-imp-repo.sh on the offline host'
#scp -r /opt/offline-update/update/update_$now/deb svc_mgmt@192.168.70.191:/opt/offline-update/update/update_$now/
