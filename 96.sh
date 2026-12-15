#!/bin/bash

if [ ! -d "$1" ]; then
    echo "Ruta incorrecta"
    exit 1
fi
find "$1" -type f \( -name '*.tmp' -o -name '*~' \) -printf '%s\n' |
awk '{suma+=$1} END {print "Ficheros:", NR, "Bytes:", suma+0}'
read -p "Borrar (s/n): " respuesta
if [ "$respuesta" = s ]; then
    find "$1" -type f \( -name '*.tmp' -o -name '*~' \) -delete
fi
