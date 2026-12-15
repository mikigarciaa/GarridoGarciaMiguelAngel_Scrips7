#!/bin/bash

fecha() { date; }
disco() { df -h; }
usuarios() { who; }
while true; do
    echo "1. Fecha  2. Disco  3. Usuarios  0. Salir"
    read -p "Opcion: " opcion
    case $opcion in
        1) fecha ;;
        2) disco ;;
        3) usuarios ;;
        0) break ;;
        *) echo "Opcion incorrecta" ;;
    esac
done
