#!/bin/sh
# Récupère la dernière version du dépôt et copie le modèle 3D dans /config/www/maison/
# (le dépôt reste HORS de /config/www : le dossier www est lisible sans connexion)
set -e
DEPOT=/config/maquette-3d
CIBLE=/config/www/maison
if [ -d "$DEPOT/.git" ]; then
  git -C "$DEPOT" pull --ff-only
else
  git clone https://github.com/nicolashebert30-del/Maquette-3D "$DEPOT"
fi
mkdir -p "$CIBLE"
cp "$DEPOT"/ha/*.glb "$CIBLE"/
ls -l "$CIBLE"
