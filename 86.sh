#!/bin/bash

nombre=Alex
mostrar() {
    local nombre=Pedro
    echo "Dentro: $nombre"
}
echo "Antes: $nombre"
mostrar
echo "Despues: $nombre"
