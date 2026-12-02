#!/bin/bash
# contrasena until

clave=""
intentos=0
until [ "$clave" = "secreto" ]; do
    read -p "Contraseña: " clave
    intentos=$((intentos+1))
done
echo "Contraseña correcta. Intentos: $intentos"
