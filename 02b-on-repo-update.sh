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
# copy the sig file from the offline host from a default sig file folder into the actual directory
cp /home/svc_mgmt/offsigfiles/upgrade_update_$now.sig /opt/offline-update/update/update_$now/
# execute the apt-offline command to pull updates in the deb folder
apt-offline get  /opt/offline-update/update/update_$now/upgrade_update_$now.sig --bundle /opt/offline-update/update/update_$now/upg.zip
echo 'copy the deb folder into the offline host folder structure and execute the 03-off-imp-repo.sh on the offline host'
#scp -r /opt/offline-update/update/update_$now/deb svc_mgmt@192.168.70.191:/opt/offline-update/update/update_$now/
