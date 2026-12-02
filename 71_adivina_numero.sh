#!/bin/bash
# adivina numero

numero=$((RANDOM % 100 + 1))
intento=0
while [ "$intento" -ne "$numero" ]; do
    read -p "Adivina el número: " intento
    if [ "$intento" -lt "$numero" ]; then
        echo "El número es mayor"
    elif [ "$intento" -gt "$numero" ]; then
        echo "El número es menor"
    else
        echo "¡Correcto!"
    fi
done
