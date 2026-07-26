#!/bin/bash
set -euo pipefail
if [[ $EUID -ne 0 ]]; then echo "[ERROR] Run as root"; exit 1; fi
echo "[INFO] Removing PostgreSQL..."
systemctl disable --now postgresql-16 2>/dev/null || true
dnf remove -y postgresql16-server postgresql16
rm -rf /var/lib/pgsql/16/data
echo "[OK] PostgreSQL removed."