#!/bin/bash

validar_numero() {
    [[ "$1" =~ ^-?(0|[1-9][0-9]*)$ ]]
}
read -p "Primer numero: " a
read -p "Segundo numero: " b
if validar_numero "$a" && validar_numero "$b"; then
    echo "Suma: $((a+b))"
    echo "Resta: $((a-b))"
    echo "Producto: $((a*b))"
else
    echo "Datos incorrectos"
fi
