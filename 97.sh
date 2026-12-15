#!/bin/bash

carpeta=$1
limite=${2:-100}
if [ ! -d "$carpeta" ]; then
    echo "Ruta incorrecta"
    exit 1
fi
mkdir -p "$carpeta/antiguos"
for fichero in "$carpeta"/*.log; do
    [ -f "$fichero" ] || continue
    tamano=$(stat -c %s "$fichero")
    if [ "$tamano" -gt "$((limite*1024))" ]; then
        nombre=$(basename "$fichero")
        fecha=$(date +%F_%H-%M-%S)
        if gzip -c "$fichero" > "$carpeta/antiguos/${nombre}_${fecha}.gz"; then
            > "$fichero"
        fi
    fi
done
