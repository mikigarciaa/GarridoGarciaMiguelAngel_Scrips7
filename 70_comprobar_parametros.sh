#!/bin/bash
# comprobar parametros

for fichero in "$@"; do
    if [ -f "$fichero" ]; then
        echo "$fichero existe"
    else
        echo "$fichero no es un fichero existente"
    fi
done
