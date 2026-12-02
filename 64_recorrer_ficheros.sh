#!/bin/bash
# recorrer ficheros

for fichero in *; do
    if [ -f "$fichero" ]; then
        tam=$(wc -c < "$fichero")
        echo "$fichero ocupa $tam bytes"
    fi
done
