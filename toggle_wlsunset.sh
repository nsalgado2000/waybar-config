#!/bin/bash
# Tela amarelada na Waybar: sem argumento mostra o estado; "alternar" liga ou desliga.
if [ "$1" = "alternar" ]; then
  if pgrep -x wlsunset >/dev/null; then
    pkill -x wlsunset
  else
    setsid -f wlsunset -T 3001 -t 3000 >/dev/null 2>&1
  fi
  sleep 0.3
  pkill -RTMIN+11 -x waybar; exit
fi
if pgrep -x wlsunset >/dev/null; then
  printf '{"text":"\uf186","class":"ligado","tooltip":"Tela amarelada ligada. Clique para desligar"}\n'
else
  printf '{"text":"\uf186","class":"desligado","tooltip":"Tela amarelada desligada. Clique para ligar"}\n'
fi
