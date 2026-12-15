#!/bin/bash

if [ "$EUID" -ne 0 ] || [ -z "$1" ]; then
    echo "Ejecuta como root e indica un servicio"
    exit 1
fi
log_msg() { echo "$(date) $1" >> /var/log/vigilante.log; }
if systemctl is-active --quiet "$1"; then
    log_msg "$1 activo"
else
    log_msg "$1 caido"
    if systemctl restart "$1"; then
        log_msg "$1 reiniciado"
    else
        log_msg "Error al reiniciar $1"
    fi
fi
