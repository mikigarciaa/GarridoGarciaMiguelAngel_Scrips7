#!/bin/bash
# piramide asteriscos

read -p "Altura: " n
for ((i=1; i<=n; i++)); do
    for ((j=1; j<=n-i; j++)); do
        printf " "
    done
    for ((j=1; j<=2*i-1; j++)); do
        printf "*"
    done
    echo
done
