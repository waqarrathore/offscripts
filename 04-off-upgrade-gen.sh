#!/usr/bin/env bash
####################################################
# this script uses apt-offline to generate         #
# a upgrade  sig for apt repos  of a offline       #
# debian based host                                #
# IMPORTANT!                                       #
# this script needs to be executed on the offline  #
# host                                             #
####################################################
# variable to create date based files/folders
now=$(date +"%d%m%Y")
# remove previous/stale upgrade files
sudo rm -rf /opt/offline-updates/upgrade/upgrade_*
# create a folder to generate upgrade sig file into
sudo mkdir /opt/offline-updates/upgrade/upgrade_$((now)) -p
# execute apt-offline to generate a upgrade sig file
sudo apt-offline set /opt/offline-updates/upgrade/upgrade_$((now))/upgrade_$((now)).sig --upgrade
# change permissions on the folders to mitigate any permission issues.
sudo chmod -R 777 /opt/offline-updates
echo move the upgrade sig file to the online/internet connected host into the offlinesigs folder and 
echo execute the 05-on-repo-upgrade.sh script.
#scp /opt/offline-updates/upgrade/upgrade_$((now))/upgrade_$((now)).sig svc_mgmt@192.168.70.190:$HOME/offsigfiles/
