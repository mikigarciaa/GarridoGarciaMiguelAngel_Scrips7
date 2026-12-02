#!/bin/bash
# mini calculadora

read -p "Primer número: " a
read -p "Segundo número: " b
read -p "Operación (+, -, x, /): " op
case $op in
    +) echo $((a+b)) ;;
    -) echo $((a-b)) ;;
    x) echo $((a*b)) ;;
    /) if [ "$b" -eq 0 ]; then
           echo "No se puede dividir entre cero"
       else
           echo $((a/b))
       fi ;;
    *) echo "Operación no válida" ;;
esac
