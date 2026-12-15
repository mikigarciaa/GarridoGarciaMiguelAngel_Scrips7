#!/bin/bash

factorial() {
    if [ "$1" -le 1 ]; then
        echo 1
    else
        resultado=$(factorial $(($1 - 1)))
        echo $(($1 * resultado))
    fi
}
read -p "Numero (0-20): " n
if [[ "$n" =~ ^(0|[1-9][0-9]*)$ ]] && [ "$n" -le 20 ]; then
    factorial "$n"
else
    echo "Numero incorrecto"
fi
