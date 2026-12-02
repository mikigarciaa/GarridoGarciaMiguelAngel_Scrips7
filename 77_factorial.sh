#!/bin/bash
# factorial

read -p "Introduce un número: " n
if [ "$n" -lt 0 ]; then
    echo "Número no válido"
    exit 1
fi
factorial=1
while [ "$n" -gt 1 ]; do
    factorial=$((factorial*n))
    n=$((n-1))
done
echo "Factorial: $factorial"
