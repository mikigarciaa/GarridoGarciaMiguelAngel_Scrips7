#!/bin/bash
# opciones comando

case $1 in
    -f) date ;;
    -u) whoami ;;
    -d) pwd ;;
    -h) echo "-f fecha, -u usuario, -d directorio, -h ayuda" ;;
    *) echo "Opción no válida. Usa -h" ;;
esac
