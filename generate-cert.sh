#!/usr/bin/env bash
set -euo pipefail

ENV_FILE=".env"
if [[ ! -f "${ENV_FILE}" ]]; then
  echo "Missing ${ENV_FILE} file with EMAIL_ADDRESS." >&2
  exit 1
fi

# shellcheck disable=SC1091
source "${ENV_FILE}"

if [[ -z "${EMAIL_ADDRESS:-}" ]]; then
  echo "EMAIL_ADDRESS is not set in ${ENV_FILE}." >&2
  exit 1
fi

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <domain>" >&2
  exit 1
fi

domain="$1"

docker run -it --rm \
  --network host \
  -v "$PWD/html:/var/www/html" \
  -v "$PWD/certs:/etc/letsencrypt" \
  certbot/certbot certonly \
  --webroot -w /var/www/html \
  -d "${domain}" \
  --email "${EMAIL_ADDRESS}" --agree-tos --no-eff-email
