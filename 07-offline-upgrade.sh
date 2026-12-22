#!/usr/bin/env bash
now=$(date +"%d%m%Y")
#apt-get upgrade -y
apt-get upgrade --no-download --fix-missing -y
