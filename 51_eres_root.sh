#!/bin/bash
# eres root

if [ "$UID" -ne 0 ]; then
    echo "Hacen falta privilegios de root"
    exit 1
fi
echo "Eres root"
