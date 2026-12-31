#!/bin/bash
# WARP na Waybar: sem argumento mostra o estado; "alternar" liga ou desliga.
estado() { timeout 3 warp-cli status 2>/dev/null; }
json() { printf '{"text":"%s","class":"%s","tooltip":"%s"}\n' "$1" "$2" "$3"; }
atualiza() { pkill -RTMIN+9 -x waybar; }

if [ "$1" = "alternar" ]; then
  if ! command -v warp-cli >/dev/null; then
    notify-send "WARP" "Ainda não está instalado."; exit
  fi
  if estado | grep -qiE 'status update: (connected|connecting)'; then
    erro=$(timeout 10 warp-cli disconnect 2>&1) && msg="VPN desligada"
  else
    erro=$(timeout 10 warp-cli connect 2>&1) && msg="VPN ligando…"
  fi
  notify-send "WARP" "${msg:-Não deu certo: ${erro:0:150}}"
  for _ in 1 2 3 4 5 6; do atualiza; sleep 1; done
  exit
fi

command -v warp-cli >/dev/null || { json "󰒙" ausente "WARP não instalado"; exit; }
s=$(estado)
case "${s,,}" in
  *"status update: connected"*)  json "󰒘" ligada "WARP ligado. Clique para desligar" ;;
  *"status update: connecting"*) json "󰒘" ligando "WARP conectando" ;;
  *"registration missing"*)      json "󰒙" ausente "Falta registrar: warp-cli registration new" ;;
  *"status update: disconnected"*) json "󰒙" desligada "WARP desligado. Clique para ligar" ;;
  *)                             json "󰒙" ausente "WARP não respondeu" ;;
esac
