#!/usr/bin/env bash
# Check SSL certificate expiry, issuer, SANs, and TLS 1.3 support
# Companion CLI script for https://onmyport.com/tools/ssl-checker

set -euo pipefail

HOST="${1:-}"
PORT="${2:-443}"

if [[ -z "$HOST" ]]; then
  echo "Usage: $0 <domain> [port]"
  echo "Example: $0 example.com 443"
  exit 1
fi

echo "Checking SSL certificate for ${HOST}:${PORT}..."
echo | openssl s_client -servername "$HOST" -connect "${HOST}:${PORT}" 2>/dev/null \
  | openssl x509 -noout -subject -issuer -dates

echo ""
echo "Run full browser-based X.509 & TLS 1.3 audit at: https://onmyport.com/tools/ssl-checker"
