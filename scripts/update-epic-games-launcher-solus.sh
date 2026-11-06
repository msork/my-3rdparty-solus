#!/bin/bash
# SETUP DIRECTORIES
sudo rm -rf ~/Downloads/epic-updater
mkdir -p ~/Downloads/epic-updater
cd ~/Downloads/epic-updater

# SET VERSION
VERSION=0.112.0

# COPY SCRIPT AND FILES
wget "https://github.com/msork/my-3rdparty-solus/blob/main/scripts/ep-update.py" -O ep-update.py
wget "https://github.com/msork/my-3rdparty-solus/blob/main/games/epic-games-launcher/actions.py" -O actions.py
wget "https://github.com/msork/my-3rdparty-solus/blob/main/games/epic-games-launcher/pspec.xml" -O pspec.xml

# RUN SCRIPT
chmod +x ep-update.py
./ep-update.py $VERSION https://launcher-public-service-prod06.ol.epicgames.com/launcher/api/installer/download/EpicGamesLauncher-x86_64.deb

# BUILD AND INSTALL EOPKG
sudo eopkg.py bi --ignore-safety pspec.xml
sudo eopkg it -y ./*.eopkg

# UPDATE PSPEC.XML
cp ./pspec.xml $SCRIPTS/../games/epic-games-launcher/pspec.xml
echo "REMEMBER TO git add . -> git commit -m 'Updated epic-games-launcher' -> git push -u origin main"

# REMOVE FILES
sudo rm -rf ~/Downloads/epic-updater
sudo rm ~/Downloads/epic-updater/epic-games-launcher-*.eopkg
