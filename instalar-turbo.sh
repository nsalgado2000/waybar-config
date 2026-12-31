#!/bin/bash
# Deixa o usuario mudar o turbo sem senha (so esse arquivo), inclusive depois de reiniciar.
set -e
echo "z /sys/devices/system/cpu/cpufreq/boost 0664 root $(id -gn) - -" | sudo tee /etc/tmpfiles.d/turbo-waybar.conf
sudo systemd-tmpfiles --create /etc/tmpfiles.d/turbo-waybar.conf
ls -l /sys/devices/system/cpu/cpufreq/boost
