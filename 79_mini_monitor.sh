#!/bin/bash
# mini monitor

for i in {1..3}; do
    echo "Hora: $(date +%H:%M:%S)" >> monitor.log
    uptime >> monitor.log
    if [ "$i" -lt 3 ]; then
        sleep 5
    fi
done
cat monitor.log
