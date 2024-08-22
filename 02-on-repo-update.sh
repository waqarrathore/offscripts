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
rm -rf /opt/offline-updates/update/update_*
# create a folder for the update files and deb folder for the updates
mkdir -p /opt/offline-updates/update/update_$[now]/deb
# copy the sig file from the offline host from a default sig file folder into the actual directory
cp $HOME/offsigfiles/update_$[now].sig /opt/offline-updates/update/update_$[now]/
# execute the apt-offline command to pull updates in the deb folder
sudo apt-offline get -d /opt/offline-updates/update/update_$[now]/deb /opt/offline-updates/update/update_$[now]/update_$[now].sig
echo 'copy the deb folder into the offline host's folder structure and execute the 02-imp-repo.sh on the offline host
#scp -r /opt/offline-updates/update/update_$[now]/deb svc_mgmt@192.168.70.191:/opt/offline-updates/update/update_$[now]/
