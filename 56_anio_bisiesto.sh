#!/bin/bash
# anio bisiesto

read -p "Introduce un año: " anio
if (( anio % 400 == 0 || (anio % 4 == 0 && anio % 100 != 0) )); then
    echo "Es bisiesto"
else
    echo "No es bisiesto"
fi
