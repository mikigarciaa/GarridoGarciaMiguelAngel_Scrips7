#!/bin/bash
# vocal consonante

read -p "Introduce una letra: " letra
case $letra in
    [aeiouAEIOUáéíóúÁÉÍÓÚüÜ]) echo "Vocal" ;;
    [a-zA-ZñÑ]) echo "Consonante" ;;
    *) echo "Introduce una única letra válida" ;;
esac
