# Start Stickman B6 Production

Use this in a fresh task with this production repository checked out. Before preflight, run `bash /absolute/path/to/stickman-b6-production/bootstrap.sh`. This works from any current directory. The bootstrap verifies and reuses the pinned installation when valid, or installs it when missing. A task must distinguish what was present before bootstrap from what appeared afterward. Cold installs require permitted access to GitHub and the configured npm and Python registries.

For the preflight block below, start at the connected Git repository. Use its complete project-scoped directing-stickman-videos skill and original pinned B6 Code Engine. Read the installed SKILL.md and references/b6-installed-production.md before working. Keep projects separate, select an unused output directory, and use local authorized inputs. Leave existing projects, approvals, portable engines and other skills untouched. A diagnostic preview grants no approval for a production render, paid services or publishing.

Run this preflight in Bash. Shell exports from environment setup may expire between commands. Reapply the exports in every render shell.

```bash
set -euo pipefail
root=$(git rev-parse --show-toplevel)
state="$root/.stickman-b6-runtime"
skill="$root/.agents/skills/directing-stickman-videos"
pin=638c095e301c4836c9d498816b77746dee65510e
tree=644fbdca4c8a6ecab42e7b3c2b48acf81b303700
test "$(cat "$state/ready")" = "$pin $tree"
test "$(git -C "$state/source" rev-parse HEAD)" = "$pin"
export B6_PYTHON="$state/venv/bin/python"
export PYTHONDONTWRITEBYTECODE=1 PYTHONPYCACHEPREFIX="$state/pycache"
export CUDA_VISIBLE_DEVICES='' OPENCV_OPENCL_RUNTIME=disabled
cd "$skill"
cat SKILL.md references/b6-installed-production.md
node scripts/autopilot.mjs doctor --style B6
```

The installer checks the commit and skill tree, installs the complete tree, runs locked npm ci, installs the B6 Python requirements in a local virtual environment, then checks the installed tree, resolved dependencies and doctor before writing the ready marker. Repeating the installation script validates the marker and installation. An unrecognized or incomplete existing entry is preserved and stops setup. Use a separate clean repository for recovery, or inspect the existing entry with its owner.

The verified host used Debian 13 x86-64, Git 2.56.1, Python 3.12.14, Node 24.22.3, npm 11.19.1 and FFmpeg/FFprobe 7.1.5-0+deb13u1. The upstream Node dependencies are @napi-rs/canvas 0.1.100 and sharp 0.35.5. Its Python pins are numpy 2.0.2, Pillow 11.3.0 and opencv-python-headless 4.13.0.92. The setup uses the host executables and verifies the dependency stack. Keep any host version differences in the task report.

For an explicitly requested bundled two-second diagnostic, continue in the same preflight shell. This uses the existing V90 voice and artwork. The project parent is unique on every run.

```bash
work=$(mktemp -d "$root/b6-diagnostic.XXXXXXXX")
project="$work/hong-kong-example"
node scripts/autopilot.mjs init "$project" --style B6 --ratio 16:9
"$B6_PYTHON" scripts/b6_production_example.py "$project"
node scripts/autopilot.mjs preview "$project" --ratio 16:9 --trusted-code --start 0 --seconds 2 --output outputs/smoke
movie="$project/outputs/smoke/preview.mp4"
ffprobe -v error -show_entries stream=codec_name,width,height,r_frame_rate,nb_frames:format=duration,size -of json "$movie"
ffmpeg -v error -xerror -err_detect explode -i "$movie" -map 0:v -map 0:a -f null -
sha256sum "$movie"
```

For an original portrait assignment, initialize a separate project with --ratio 9:16. Author its own plan, scene and audio before preview. For 1080×1920 set the plan dimensions and generate the corresponding upstream caption profile. Use the native portrait preview command and verify the encoded dimensions. Obtain the owner's approval before production steps that require it.

Check and report fresh task startup, bootstrap and rendering durations separately. A bootstrap pass is not proof of automatic startup discovery. Never enable production schedules or publish media without separate approval.

Before production, run `bash /absolute/path/to/stickman-b6-production/check-upstream.sh`. This bounded read-only check reports the current upstream HEAD. Only the validated pin is installed. For an existing installation at a different pin, keep that checkout for rollback and bootstrap a separate clean checkout of the validated owner revision.
