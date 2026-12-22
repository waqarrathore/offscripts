#!/usr/bin/env bash
####################################################
# this script uses apt-offline to install updates  #
# a for apt repos  of a offline                    #
# debian based host                                #
# IMPORTANT!                                       #
# this script needs to be executed on the offline  #
####################################################
# variable to generate/access files and folders with date names used in these scripts
now=$(date +"%d%m%Y")
# import the update files
#apt-offline install /opt/offline-update/update/update_$now/upgrade_$now.zip
apt-offline install /opt/offline-update/update/update_$now/upgrade
apt-get upgrade --no-download --fix-missing -y
