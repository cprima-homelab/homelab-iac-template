#!/usr/bin/env bash
# Render DietPi bootstrap templates using values from .env.
# Usage: ./render.sh [path/to/.env]
# Output: output/ (gitignored) — copy contents to SD card boot partition.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ENV_FILE="${1:-${SCRIPT_DIR}/.env}"

if [ ! -f "$ENV_FILE" ]; then
    echo "Error: $ENV_FILE not found." >&2
    echo "       Copy .env.example to .env and fill in real values." >&2
    exit 1
fi

set -a
# shellcheck source=/dev/null
source "$ENV_FILE"
set +a

mkdir -p "${SCRIPT_DIR}/output"

# Variables to substitute — listed explicitly so shell vars inside
# Automation_Custom_Script.sh are not accidentally expanded.
VARS='${DIETPI_HOSTNAME}${DIETPI_LOCALE}${DIETPI_KEYBOARD_LAYOUT}${DIETPI_TIMEZONE}'
VARS+='${DIETPI_SSH_PUBKEY}${DIETPI_PASSWORD}'
VARS+='${DIETPI_WIFI_ENABLED}${DIETPI_WIFI_COUNTRY_CODE}${DIETPI_WIFI_SSID}${DIETPI_WIFI_KEY}'
VARS+='${SALT_MASTER_IP}${SALT_MINION_ID}'

for tmpl in "${SCRIPT_DIR}/templates/"*; do
    out="${SCRIPT_DIR}/output/$(basename "$tmpl")"
    envsubst "$VARS" < "$tmpl" > "$out"
    echo "  $(basename "$tmpl") → output/"
done

chmod +x "${SCRIPT_DIR}/output/Automation_Custom_Script.sh"
echo ""
echo "Done. Copy output/* to the boot partition of the DietPi SD card."
