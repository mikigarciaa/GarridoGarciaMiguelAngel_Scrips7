#!/bin/bash
# leer lineas

read -p "Nombre del fichero: " fichero
n=1
while IFS= read -r linea || [ -n "$linea" ]; do
    echo "$n. $linea"
    n=$((n+1))
done < "$fichero"
