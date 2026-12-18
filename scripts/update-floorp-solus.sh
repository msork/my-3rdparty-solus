#!/bin/bash
# VARIABLES
$SCRIPTS=pwd
VERSION=12.21.6

# SETUP DIRECTORIES
sudo rm -rf ~/Downloads/floorp-updater
mkdir -p ~/Downloads/floorp-updater
cd ~/Downloads/floorp-updater

# COPY SCRIPT AND FILES
wget 'https://raw.githubusercontent.com/msork/my-3rdparty-solus/refs/heads/main/scripts/ep-update.py' -O ep-update.py
wget 'https://raw.githubusercontent.com/msork/my-3rdparty-solus/refs/heads/main/network/web/browser/floorp/actions.py' -O actions.py
wget 'https://raw.githubusercontent.com/msork/my-3rdparty-solus/refs/heads/main/network/web/browser/floorp/pspec.xml' -O pspec.xml

# RUN SCRIPT
chmod +x ep-update.py
./ep-update.py $VERSION "https://github.com/Floorp-Projects/Floorp/releases/latest/download/floorp-$VERSION.deb"

# BUILD AND INSTALL EOPKG
sudo eopkg.py bi --ignore-safety pspec.xml
sudo eopkg it -y ./*.eopkg

# UPDATE PSPEC.XML
cp ./pspec.xml $SCRIPTS/../network/web/browser/floorp/pspec.xml
echo "REMEMBER TO git add . -> git commit -m 'Updated floorp' -> git push -u origin main"

# REMOVE FILES
sudo rm -rf ~/Downloads/floorp-updater
sudo rm ~/Downloads/floorp-updater/*floorp*.eopkg
