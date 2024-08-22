now=$(date +"%d%m%Y")
sudo apt-offline install /opt/offline-updates/update/update_$[now]/deb
sudo apt-get update
