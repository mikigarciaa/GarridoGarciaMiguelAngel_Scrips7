#!/bin/bash

# Buscar fichero y contar vocales
buscar() {
    read -p "Nombre: " nombre
    ruta=$(find / -type f -name "$nombre" -print -quit 2>/dev/null)
    if [ -n "$ruta" ]; then
        echo "$ruta"
        grep -oi '[aeiou]' "$ruta" | wc -l
    else
        echo "No encontrado"
    fi
}
# Crear fichero con valores por defecto
crear() {
    read -p "Nombre (prueba.txt): " nombre
    read -p "Tamano en KB (10): " tamano
    nombre=${nombre:-prueba.txt}
    tamano=${tamano:-10}
    if [ -e "$nombre" ]; then
        echo "Ya existe"
    elif [[ "$tamano" =~ ^[0-9]+$ ]]; then
        truncate -s "${tamano}K" -- "$nombre"
    fi
}
# Lista sin duplicados
compra() {
    touch compra.txt
    read -p "Producto: " producto
    if [ -n "$producto" ] && ! grep -Fxiq -- "$producto" compra.txt; then
        echo "$producto" >> compra.txt
    fi
    cat compra.txt
    echo "Total: $(wc -l < compra.txt)"
}
# Menu principal
while true; do
    echo "1. Buscar  2. Crear  3. Compra  0. Salir"
    read -p "Opcion: " opcion
    case $opcion in
        1) buscar ;;
        2) crear ;;
        3) compra ;;
        0) break ;;
        *) echo "Opcion incorrecta" ;;
    esac
done
