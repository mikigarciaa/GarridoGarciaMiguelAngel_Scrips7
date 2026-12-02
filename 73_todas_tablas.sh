#!/bin/bash
# todas tablas

for n in {1..10}; do
    for i in {1..10}; do
        echo "$n x $i = $((n*i))"
    done
    echo "----------------"
done
