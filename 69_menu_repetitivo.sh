#!/bin/bash
# menu repetitivo

opcion=""
while [ "$opcion" != "0" ]; do
    echo "1) Fecha"
    echo "2) Usuarios conectados"
    echo "3) Directorio actual"
    echo "0) Salir"
    read -p "Opción: " opcion
    case $opcion in
        1) date ;;
        2) who ;;
        3) pwd ;;
        0) echo "Adiós" ;;
        *) echo "Opción no válida" ;;
    esac
done
