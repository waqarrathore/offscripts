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
rm -rf /opt/offline-update/update/update_*
# create a new folder based on today's date for the update sig file
mkdir -p /opt/offline-update/update/update_$now
# generate a sig file with today's date as part of the file name.
apt-offline set /opt/offline-update/update/update_$now/cache_update_$now.sig --update
echo 'move the sig file in the staging folder offsigfiles on the online server. '
echo 'Then execute the 02a-on-repo-update.sh on the online server'

# scp /opt/offline-update/update/update_$now/update_$now.sig svc_mgmt@192.168.70.190:$HOME/offsigfiles/
