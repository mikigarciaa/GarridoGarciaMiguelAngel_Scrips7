#!/bin/bash
# hay internet

ping -c 1 -W 3 8.8.8.8 > /dev/null 2>&1
if [ $? -eq 0 ]; then
    echo "Hay conexión"
else
    echo "No hay respuesta al ping"
fi
