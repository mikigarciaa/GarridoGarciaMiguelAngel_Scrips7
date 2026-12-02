#!/bin/bash
# suma hasta n

read -p "Introduce N: " n
suma=0
i=1
while [ "$i" -le "$n" ]; do
    suma=$((suma+i))
    i=$((i+1))
done
echo "Suma: $suma"
