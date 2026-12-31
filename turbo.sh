#!/bin/bash
# Turbo do processador na Waybar: sem argumento mostra o estado; "alternar" liga ou desliga.
B=/sys/devices/system/cpu/cpufreq/boost
if [ "$1" = "alternar" ]; then
  if [ ! -w "$B" ]; then notify-send "Turbo" "Falta a permissão. Rode ~/.config/waybar/instalar-turbo.sh"; exit; fi
  if [ "$(cat $B)" = 1 ]; then n=0; m="Turbo desligado: esquenta menos"; else n=1; m="Turbo ligado: mais rápido, esquenta mais"; fi
  if echo $n > "$B" && [ "$(cat $B)" = $n ]; then notify-send "Turbo" "$m"; else notify-send "Turbo" "Não consegui mudar."; fi
  pkill -RTMIN+10 -x waybar; exit
fi
if [ "$(cat $B)" = 1 ]; then
  printf '{"text":"\uf135","class":"ligado","tooltip":"Turbo ligado. Clique para desligar"}\n'
else
  printf '{"text":"\uf135","class":"desligado","tooltip":"Turbo desligado. Clique para ligar"}\n'
fi
