#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$DIR/config.env"
PORT="${1:-}"
if [[ -z "$PORT" ]]; then
  echo "Usage: ./open_rp2350_monitor.sh /dev/cu.usbserial-XXXX"
  "$DIR/list_ports.sh"
  exit 1
fi
"$PYTHON_BIN" -m serial.tools.miniterm "$PORT" 115200