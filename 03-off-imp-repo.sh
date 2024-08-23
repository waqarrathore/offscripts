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
sudo apt-offline install /opt/offline-updates/update/update_$((now))/deb
sudo apt-get update
