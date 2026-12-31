#!/bin/bash
# Instala o WARP oficial da Cloudflare. Eles ainda nao tem pacote pro Fedora 45, entao usa o do 44.
set -e
sudo tee /etc/yum.repos.d/cloudflare-warp.repo >/dev/null <<'R'
[cloudflare-warp-stable]
name=cloudflare-warp-stable
baseurl=https://pkg.cloudflareclient.com/rpm/44
enabled=1
type=rpm
gpgcheck=1
repo_gpgcheck=1
gpgkey=https://pkg.cloudflareclient.com/pubkey.gpg
R
sudo dnf install -y cloudflare-warp
sudo systemctl enable --now warp-svc
pkill -RTMIN+9 -x waybar || true
echo "Instalado. Agora rode: warp-cli registration new"
