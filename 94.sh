#!/bin/bash

archivo="informe_$(hostname)_$(date +%F).txt"
cat /etc/os-release > "$archivo"
uname -r >> "$archivo"
hostname -I >> "$archivo"
uptime >> "$archivo"
df -h >> "$archivo"
free -h >> "$archivo"
ps aux --sort=-%cpu | head -6 >> "$archivo"
echo "Informe: $archivo"
