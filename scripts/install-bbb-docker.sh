#!/usr/bin/env bash
set -euo pipefail

DOMAIN="${1:-}"
EMAIL="${2:-}"
INSTALL_DIR="${INSTALL_DIR:-/opt/bigbluebutton-docker}"

if [[ -z "${DOMAIN}" || -z "${EMAIL}" ]]; then
  echo "usage: sudo bash scripts/install-bbb-docker.sh bbb.example.com admin@example.com" >&2
  exit 2
fi

if [[ "${EUID}" -ne 0 ]]; then
  echo "run as root with sudo" >&2
  exit 1
fi

apt-get update
apt-get install -y ca-certificates curl git gnupg lsb-release openssl

install -m 0755 -d /etc/apt/keyrings
if [[ ! -f /etc/apt/keyrings/docker.gpg ]]; then
  curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg
  chmod a+r /etc/apt/keyrings/docker.gpg
fi

# shellcheck source=/dev/null
. /etc/os-release
cat >/etc/apt/sources.list.d/docker.list <<EOF
deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu ${VERSION_CODENAME} stable
EOF

apt-get update
apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

mkdir -p "$(dirname "${INSTALL_DIR}")"
if [[ ! -d "${INSTALL_DIR}/.git" ]]; then
  git clone https://github.com/bigbluebutton/docker.git "${INSTALL_DIR}"
else
  git -C "${INSTALL_DIR}" pull --ff-only
fi

cd "${INSTALL_DIR}"
if [[ -x ./scripts/setup ]]; then
  ./scripts/setup
fi

cat <<EOF

Prepared official BigBlueButton Docker repo at:
  ${INSTALL_DIR}

Next manual values to set in the generated .env/config files:
  DOMAIN=${DOMAIN}
  LETSENCRYPT_EMAIL=${EMAIL}
  TURN/STUN details if required by the network
  Recording, SMTP, branding, and integration secrets

After review, start with the official repo's documented compose command.
EOF
