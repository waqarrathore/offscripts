#!/usr/bin/env bash
####################################################
# this script uses apt-offline to generate         #
# a update  sig for apt repos  of a offline        #
# debian based host                                #
# IMPORTANT!                                       #
# this script needs to be executed on the offline  #
####################################################
# set the date variable used to create date based file and directory names
now=$(date +"%d%m%Y")
# remove previous file and folder
sudo rm -rf /opt/offline-update/update/update_*
# create a new folder based on today's date for the update sig file
sudo mkdir -p /opt/offline-update/update/update_$((now))
sudo chown -R ospuser:ospuser /opt
sudo chown -R ospuser:ospuser /opt/offline-update
sudo chown -R ospuser:ospuser /opt/offline-update/update_$((now))
# generate a sig file with today's date as part of the file name.
sudo apt-offline set /opt/offline-update/update/update_$((now))/update_$((now)).sig --update
sudo chown -R ospuser:ospuser /opt/offline-update/update/update_$((now))/update_$((now)).sig
echo 'move the sig file in the staging folder offsigfiles on the online server. '
echo 'Then execute the 02-on-repo-update.sh on the online server'

# scp /opt/offline-updates/update/update_$((now))/update_$((now)).sig svc_mgmt@192.168.70.190:$HOME/offsigfiles/
