#!/bin/bash
# renombrado masivo

for fichero in *.txt; do
    if [ -f "$fichero" ]; then
        mv -n -- "$fichero" "bak_$fichero"
    fi
done
