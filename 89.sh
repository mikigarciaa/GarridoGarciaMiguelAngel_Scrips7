#!/bin/bash

log_msg() {
    echo "$(date) - $1" >> actividad.log
}
log_msg "Inicio"
who
log_msg "Usuarios consultados"
log_msg "Fin"
