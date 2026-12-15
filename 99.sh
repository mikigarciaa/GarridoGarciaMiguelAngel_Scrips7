#!/bin/bash

archivo=${1:-/var/log/auth.log}
if [ ! -r "$archivo" ]; then
    echo "No se puede leer el log"
    exit 1
fi
echo "Usuarios:"
grep 'Failed password' "$archivo" | sed -E 's/.*Failed password for (invalid user )?([^ ]+) from .*/\2/' | sort | uniq -c | sort -nr | head -5
echo "IPs:"
grep 'Failed password' "$archivo" | sed -E 's/.* from ([^ ]+).*/\1/' | sort | uniq -c | sort -nr | head -5
