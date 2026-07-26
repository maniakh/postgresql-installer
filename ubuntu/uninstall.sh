#!/bin/bash
set -euo pipefail
if [[ $EUID -ne 0 ]]; then echo "[ERROR] Run as root"; exit 1; fi
echo "[INFO] Removing PostgreSQL..."
systemctl disable --now postgresql 2>/dev/null || true
apt-get purge -y postgresql postgresql-contrib postgresql-client && apt-get autoremove -y
rm -f /etc/apt/sources.list.d/pgdg.list
rm -rf /var/lib/postgresql
echo "[OK] PostgreSQL removed."