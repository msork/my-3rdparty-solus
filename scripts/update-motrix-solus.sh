#!/bin/bash
# SETUP DIRECTORIES
$SCRIPTS=pwd
sudo rm -rf ~/Downloads/motrix-updater
mkdir -p ~/Downloads/motrix-updater
cd ~/Downloads/motrix-updater

VERSION=2.7.2

# COPY SCRIPT AND FILES
wget 'https://raw.githubusercontent.com/msork/my-3rdparty-solus/refs/heads/main/scripts/ep-update.py' -O ep-update.py
wget 'https://raw.githubusercontent.com/msork/my-3rdparty-solus/refs/heads/main/network/download/motrix/actions.py' -O actions.py
wget 'https://raw.githubusercontent.com/msork/my-3rdparty-solus/refs/heads/main/network/download/motrix/pspec.xml' -O pspec.xml

# RUN SCRIPT
chmod +x ep-update.py
./ep-update.py $VERSION https://github.com/agalwood/Motrix/releases/latest/download/Motrix_${VERSION}_amd64.deb

# BUILD AND INSTALL EOPKG
sudo eopkg.py bi --ignore-safety pspec.xml
sudo eopkg it -y ./*.eopkg

# UPDATE PSPEC.XML
cp ./pspec.xml $SCRIPTS/../network/download/motrix/pspec.xml
echo "REMEMBER TO git add . -> git commit -m 'Updated motrix' -> git push -u origin main"

# REMOVE FILES
sudo rm -rf ~/Downloads/motrix-updater
sudo rm ~/Downloads/motrix-updater/motrix-*.eopkg
