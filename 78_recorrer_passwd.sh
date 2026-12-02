#!/bin/bash
# recorrer passwd

while IFS=: read -r usuario clave uid gid datos home shell; do
    printf "El usuario %-20s usa la shell %s\n" "$usuario" "$shell"
done < /etc/passwd
