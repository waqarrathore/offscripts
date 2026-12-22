#!/usr/bin/env bash
######################################################
# this script uses apt-offline to use a sig file     #
# generated on a offline host to pull a repo update  #
# from the internet for an offline debian based host #
# online/internet conneced host                      #
######################################################
# variable for creating date based file/folder names
now=$(date +"%d%m%Y")
# copy the sig file from the offline host from a default sig file folder into the actual directory
cp /home/svc_mgmt/offsigfiles/upgrade_update_$now.sig /opt/offline-update/update/update_$now/
# execute the apt-offline command to pull updates in the deb folder
apt-offline get -d /opt/offline-update/update/update_$now/upgrade /opt/offline-update/update/update_$now/upgrade_update_$now.sig 
echo 'copy the upgrade folder into the offline host folder structure /opt/offline-update/update/update_$now/ and execute the 06-offline-import-upgrade-folder.sh on the offline host'
