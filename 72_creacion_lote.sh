#!/bin/bash
# creacion lote

for i in {1..10}; do
    numero=$(printf "%02d" "$i")
    touch "fich$numero.txt"
done
contador=0
for fichero in fich0[1-9].txt fich10.txt; do
    if [ -f "$fichero" ]; then
        contador=$((contador+1))
    fi
done
echo "Ficheros comprobados: $contador"
