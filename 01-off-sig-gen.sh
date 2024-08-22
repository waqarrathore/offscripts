now=$(date +"%d%m%Y")
rm -rf /opt/offline-updates/update/update_*
mkdir -p /opt/offline-updates/update/update_$[now]
sudo apt-offline set /opt/offline-updates/update/update_$[now]/update_$[now].sig --update
scp /opt/offline-updates/update/update_$[now]/update_$[now].sig svc_mgmt@192.168.70.190:$HOME/offsigfiles/
