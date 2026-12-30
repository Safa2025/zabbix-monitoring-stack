#!/usr/bin/env sh
# Starts the monitoring stack on Linux/macOS
set -e
cd "$(dirname "$0")/.."
[ -f .env ] || { cp .env.example .env; echo "Created .env - change the passwords."; }
docker compose up -d
docker compose ps
echo "Zabbix web : http://localhost:8081  (Admin / zabbix)"
echo "Grafana    : http://localhost:3000"
