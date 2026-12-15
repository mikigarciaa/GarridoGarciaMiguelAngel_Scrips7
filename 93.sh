#!/bin/bash

umbral=${1:-80}
df -P | tail -n +2 | while read -r disco total usado libre porcentaje montaje; do
    porcentaje=${porcentaje%\%}
    if [ "$porcentaje" -gt "$umbral" ]; then
        echo "$(date) $disco al $porcentaje%" | tee -a disco.log
    fi
done
