#!/bin/bash

if [ "$EUID" -ne 0 ] || [ ! -f "$1" ]; then
    echo "Ejecuta como root e indica un fichero"
    exit 1
fi
creados=0
omitidos=0
errores=0
while IFS=: read -r usuario grupo; do
    [ -z "$usuario" ] && continue
    if id "$usuario" >/dev/null 2>&1; then
        ((omitidos++))
    else
        if ! getent group "$grupo" >/dev/null; then
            groupadd -- "$grupo"
        fi
        if useradd -m -g "$grupo" -- "$usuario"; then
            ((creados++))
        else
            ((errores++))
        fi
    fi
done < "$1"
echo "Creados: $creados, omitidos: $omitidos, errores: $errores"
