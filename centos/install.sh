#!/bin/bash
set -euo pipefail

if [[ $EUID -ne 0 ]]; then
  echo "[ERROR] Run as root: sudo bash install.sh"
  exit 1
fi

echo "[INFO] Installing PostgreSQL 16 on CentOS..."

. /etc/os-release
dnf install -y "https://download.postgresql.org/pub/repos/yum/reporpms/EL-${VERSION_ID%%.*}-x86_64/pgdg-redhat-repo-latest.noarch.rpm"
dnf -qy module disable postgresql 2>/dev/null || true
dnf install -y postgresql16-server postgresql16
/usr/pgsql-16/bin/postgresql-16-setup initdb
systemctl enable --now postgresql-16

echo "[OK] PostgreSQL 16 installed successfully."
psql --version
echo "[INFO] Connect: sudo -u postgres psql"