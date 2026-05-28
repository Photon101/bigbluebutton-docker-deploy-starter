#!/usr/bin/env bash
set -euo pipefail

DOMAIN="${1:-}"

if [[ -z "${DOMAIN}" ]]; then
  echo "usage: sudo bash scripts/preflight.sh bbb.example.com" >&2
  exit 2
fi

echo "== host =="
hostnamectl || true

echo
echo "== os =="
if [[ -r /etc/os-release ]]; then
  cat /etc/os-release
fi

echo
echo "== resources =="
nproc
free -h
df -h /

echo
echo "== domain =="
getent ahosts "${DOMAIN}" || true
dig +short A "${DOMAIN}" || true
dig +short AAAA "${DOMAIN}" || true

echo
echo "== listening ports =="
ss -tulpn | awk 'NR == 1 || /:(80|443|7443|5066|16384|32768)/'

echo
echo "== apache and ispconfig hints =="
systemctl is-active apache2 || true
systemctl is-active nginx || true
systemctl is-active mysql || true
systemctl is-active mariadb || true
test -d /usr/local/ispconfig && echo "ISPConfig directory present" || echo "ISPConfig directory not found"

echo
echo "== firewall =="
ufw status verbose || true
iptables -S | head -80 || true

echo
echo "== docker =="
docker --version || true
docker compose version || true

echo
echo "Preflight complete. Review DNS, Cloudflare proxy state, firewall, and port conflicts before installing BigBlueButton."
