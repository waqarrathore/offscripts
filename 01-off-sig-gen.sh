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
rm -rf /opt/offline-updates/update/update_*
# create a new folder based on today's date for the update sig file
mkdir -p /opt/offline-updates/update/update_$[now]
# generate a sig file with today's date as part of the file name.
sudo apt-offline set /opt/offline-updates/update/update_$[now]/update_$[now].sig --update

echo move the file in the folder /opt/offline-updates/update/update_$[now]/update_$[now].sig
echo onto the online internet connected server into the offlinesig folder and execute the 01-on-sig.sh

# scp /opt/offline-updates/update/update_$[now]/update_$[now].sig svc_mgmt@192.168.70.190:$HOME/offsigfiles/
