#!/bin/bash

if [ ! -d "$1" ]; then
    echo "Carpeta incorrecta"
    exit 1
fi
mkdir -p ~/backups
nombre=$(basename "$1")
fecha=$(date +%F)
tar -czf "$HOME/backups/${nombre}_${fecha}.tar.gz" -- "$1" &&
find ~/backups -maxdepth 1 -type f -name '*.tar.gz' -mmin +10080 -delete
