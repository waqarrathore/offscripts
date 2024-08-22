now=$(date +"%d%m%Y")
sudo rm -rf /opt/offline-updates/upgrade/upgrade_*
sudo mkdir /opt/offline-updates/upgrade/upgrade_$[now] -p
sudo apt-offline set /opt/offline-updates/upgrade/upgrade_$[now]/upgrade_$[now].sig --upgrade
sudo chmod -R 777 /opt/offline-updates
scp /opt/offline-updates/upgrade/upgrade_$[now]/upgrade_$[now].sig svc_mgmt@192.168.70.190:$HOME/offsigfiles/
