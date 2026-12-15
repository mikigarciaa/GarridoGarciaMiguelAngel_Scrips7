#!/bin/bash

maximo() {
    if [ "$1" -gt "$2" ]; then
        echo "$1"
    else
        echo "$2"
    fi
}
es_par() {
    if [ $(($1 % 2)) -eq 0 ]; then
        return 0
    else
        return 1
    fi
}
maximo 8 4
es_par 8
if [ $? -eq 0 ]; then
    echo "Par"
else
    echo "Impar"
fi
