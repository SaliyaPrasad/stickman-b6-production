#!/usr/bin/env bash
# Run via bootstrap.sh or invoke this file by its absolute path.
(
set -euo pipefail
pin=638c095e301c4836c9d498816b77746dee65510e
tree=644fbdca4c8a6ecab42e7b3c2b48acf81b303700
name=directing-stickman-videos
script=$(readlink -f -- "${BASH_SOURCE[0]}")
root=$(cd -- "$(dirname -- "$script")" && pwd -P)
cd -- "$root"
[[ "$(git rev-parse --show-toplevel)" == "$root" ]] || { echo "B6 setup stopped: script is not at a Git checkout root" >&2; exit 1; }
state="$root/.stickman-b6-runtime"
entry="$root/.agents/skills/$name"
stop() { echo "B6 setup stopped: $*" >&2; exit 1; }
set -E
trap 'code=$?; printf "B6 setup failed at line %s (exit %s); files preserved for inspection.\n" "$LINENO" "$code" >&2; exit "$code"' ERR
echo "B6 setup: verifying prerequisites and pinned runtime."
for tool in git python3 node npm ffmpeg ffprobe tar; do command -v "$tool" >/dev/null || stop "missing $tool"; done
for dir in "$root/.agents" "$root/.agents/skills" "$state"; do
  [[ ! -L "$dir" ]] || stop "unexpected symlink $dir"
done
export B6_PYTHON="$state/venv/bin/python"
export PYTHONDONTWRITEBYTECODE=1 PYTHONPYCACHEPREFIX="$state/pycache"
export CUDA_VISIBLE_DEVICES='' OPENCV_OPENCL_RUNTIME=disabled
export npm_config_cache="$state/npm-cache" PIP_CACHE_DIR="$state/pip-cache"
verify() {
  [[ "$(git -C "$state/source" rev-parse HEAD)" == "$pin" ]]
  [[ "$(git -C "$state/source" rev-parse "HEAD:skills/$name")" == "$tree" ]]
  # Rebuild the Git tree from installed files in an isolated temporary index.
  # Exclude generated dependencies; detect edits, executable bits and extra source files.
  local idx
  idx=$(mktemp -d "$state/index.XXXXXXXX")
  (
    cd "$entry"
    export GIT_DIR="$state/source/.git" GIT_WORK_TREE="$entry" GIT_INDEX_FILE="$idx/index"
    git -c core.sparseCheckout=false -c core.sparseCheckoutCone=false -c core.autocrlf=false add --force -- . ':(exclude)node_modules'
    [[ "$(git write-tree)" == "$tree" ]]
  )
  rm -- "$idx/index"
  rmdir -- "$idx"
  "$B6_PYTHON" -c 'import cv2,numpy,PIL; assert (cv2.__version__,numpy.__version__,PIL.__version__)==("4.13.0","2.0.2","11.3.0")'
  (cd "$entry" && npm ls --all --offline >/dev/null && node scripts/autopilot.mjs doctor --style B6 |
    python3 -c 'import json,sys; d=json.load(sys.stdin); print(json.dumps(d,indent=2)); c=d["checks"]; assert c.get("b6_complete_pack") and c.get("b6_python_paint_dependencies") and len(c)==10 and all(c.values())')
}
if [[ -e "$entry" || -L "$entry" || -e "$state" ]]; then
  [[ -d "$entry" && ! -L "$entry" && -f "$state/ready" && ! -L "$state/ready" ]] || stop "existing or partial installation; preserved"
  [[ "$(cat "$state/ready")" == "$pin $tree" ]] || stop "different installation marker; preserved"
  verify
  echo "Pinned B6 dependencies and doctor verified; reusing installation."
  exit 0
fi
echo "B6 setup: fetching pinned upstream, then installing local dependencies."
mkdir "$state"
git init -q "$state/source"
git -C "$state/source" fetch --depth=1 https://github.com/kaomei/stickman-video-director.git "$pin"
git -C "$state/source" sparse-checkout set --cone "skills/$name"
git -C "$state/source" -c advice.detachedHead=false checkout --detach FETCH_HEAD
[[ "$(git -C "$state/source" rev-parse HEAD)" == "$pin" ]]
[[ "$(git -C "$state/source" rev-parse "HEAD:skills/$name")" == "$tree" ]]
mkdir -p "$root/.agents/skills"
mkdir "$entry"
cp -a "$state/source/skills/$name/." "$entry/"
python3 -m venv "$state/venv"
"$B6_PYTHON" -m pip install -r "$entry/assets/b6/hong-kong-v90/requirements.txt"
(cd "$entry" && npm ci --no-audit --no-fund)
echo "B6 setup: validating source, dependencies and all 10 doctor checks."
verify
printf '%s %s\n' "$pin" "$tree" > "$state/ready"
echo "Project-scoped B6 installation verified."
)
