#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$DIR/config.env"
PORT="${1:-}"
if [[ -z "$PORT" ]]; then
  echo "Usage: ./open_range_test_sta.sh /dev/cu.usbserial-XXXX"
  "$DIR/list_ports.sh"
  exit 1
fi
REPO_DIR="$REPO_DIR"
ELF="$REPO_DIR/examples/range_test_sta/build/range_test_sta.elf"function run_monitor() {
  local PORT="$1"
  local ELF="$2"
  local IDF_MON=""
  if [[ -n "${IDF_PATH:-}" && -f "$IDF_PATH/tools/idf_monitor.py" ]]; then
    IDF_MON="$IDF_PATH/tools/idf_monitor.py"
  fi
  if [[ -n "$IDF_MON" && -f "$ELF" ]]; then
    "$PYTHON_BIN" "$IDF_MON" -p "$PORT" -b 115200 "$ELF"
  else
    "$PYTHON_BIN" -m serial.tools.miniterm "$PORT" 115200
  fi
}run_monitor "$PORT" "$ELF"