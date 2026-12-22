#!/usr/bin/env bash
# Manual recovery: reload the T1 Touch Bar path. Runs as root via sudoers NOPASSWD.
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin

if [ ! -e /dev/dri/touchbar ]; then
  if lsmod | grep -q '^appletbdrm'; then
    modprobe -r appletbdrm 2>/dev/null || true
    sleep 1
  fi
  modprobe appletbdrm 2>/dev/null || true
  udevadm settle --timeout=3 2>/dev/null || true
fi

systemctl restart t1-touchbar-hw.socket 2>/dev/null || true
systemctl restart t1-touchbar-hw.service || true
systemctl restart t1-xart-storage@eth0.service 2>/dev/null || true
