#!/bin/bash
# servicio activo

if systemctl is-active --quiet "$1"; then
    echo "El servicio está activo"
else
    echo "El servicio no está activo"
fi
