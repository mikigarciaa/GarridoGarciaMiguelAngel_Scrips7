#!/bin/bash

# Solo para una red de practicas
if [ "$EUID" -ne 0 ]; then
    echo "Debes ser root"
    exit 1
fi
read -p "Nombre de carpeta: " nombre
if ! [[ "$nombre" =~ ^[a-zA-Z0-9_-]+$ ]]; then
    exit 1
fi
if ! command -v smbd >/dev/null; then
    apt update
    apt install -y samba || exit 1
fi
if grep -Fxq "[$nombre]" /etc/samba/smb.conf; then
    echo "Ya existe"
    exit 1
fi
mkdir -p "/srv/$nombre"
chmod 777 "/srv/$nombre"
cp /etc/samba/smb.conf /etc/samba/smb.conf.bak
cat >> /etc/samba/smb.conf <<EOF

[$nombre]
    path = /srv/$nombre
    guest ok = yes
    read only = no
    browseable = yes
EOF
if testparm -s >/dev/null; then
    systemctl restart smbd
else
    cp /etc/samba/smb.conf.bak /etc/samba/smb.conf
fi
