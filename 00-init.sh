#!/usr/bin/env bash
now=$(date +"%d%m%Y")
sudo mkdir -p /opt/offline-updates/update/
sudo mkdir -p /opt/offline-updates/upgrade/
sudo chown -R ospuser:ospuser /opt/offline-updates
