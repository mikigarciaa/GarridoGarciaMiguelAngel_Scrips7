#!/bin/bash
# suma

suma=0
while true; do
    read -p "Introduce un número: " n
    if [ "$n" -lt 0 ]; then
        continue
    fi
    if [ "$n" -eq 0 ]; then
        break
    fi
    suma=$((suma+n))
done
echo "Suma: $suma"
