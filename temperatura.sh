#!/bin/bash
# Temperatura do processador, com a ventoinha ao passar o mouse.
t=$(( $(cat /sys/class/thermal/thermal_zone0/temp) / 1000 ))
f=$(cat /sys/class/hwmon/hwmon*/fan1_input 2>/dev/null | head -n1)
if [ $t -ge 80 ]; then i='\uf769'; c=critical; elif [ $t -lt 40 ]; then i='\uf76b'; c=normal; else i='\uf2c9'; c=normal; fi
printf '{"text":"%s°C '"$i"'","class":"%s","tooltip":"Processador: %s°C\\nVentoinha: %s RPM"}\n' "$t" "$c" "$t" "${f:-?}"
