#!/bin/bash
# usuarios humanos

while IFS=: read -r usuario clave uid gid datos home shell; do
    if [ "$uid" -ge 1000 ]; then
        echo "$usuario: $uid"
    fi
done < /etc/passwd
