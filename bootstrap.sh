#!/usr/bin/env bash
set -euo pipefail
script=$(readlink -f -- "${BASH_SOURCE[0]}")
root=$(cd -- "$(dirname -- "$script")" && pwd -P)
if [[ ! -f "$root/Install_Script.sh" || -L "$root/Install_Script.sh" ]]; then
  echo "B6 bootstrap stopped: missing or unexpected Install_Script.sh" >&2
  exit 1
fi
exec bash "$root/Install_Script.sh"
