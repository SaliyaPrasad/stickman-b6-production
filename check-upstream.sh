#!/usr/bin/env bash
# Advisory only. Query the canonical upstream without fetching objects or changing refs.
set -u
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
pin=$(sed -nE 's/^pin=([0-9a-f]{40})$/\1/p' "$root/Install_Script.sh")
if [[ ! $pin =~ ^[0-9a-f]{40}$ ]] || ! command -v timeout >/dev/null; then
  echo 'B6 upstream check skipped: pin or timeout unavailable.'
  exit 0
fi
if ! ref=$(GIT_TERMINAL_PROMPT=0 timeout -k 2s 10s git ls-remote --exit-code https://github.com/kaomei/stickman-video-director.git HEAD 2>/dev/null); then
  echo 'B6 upstream check skipped: upstream unreachable.'
  exit 0
fi
head=${ref%%$'\t'*}
if [[ ! $head =~ ^[0-9a-f]{40}$ ]]; then
  echo 'B6 upstream check skipped: unexpected response.'
elif [[ $head == "$pin" ]]; then
  echo "Upstream HEAD matches the validated B6 pin $pin."
else
  echo "Upstream HEAD $head differs from the validated B6 pin $pin. Separate validation is required before promotion."
fi
