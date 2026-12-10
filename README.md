# Stickman B6 Production

Automated animation production using Codex Cloud.

## Bootstrap in Codex Cloud

Use the existing **Stickman B6 Production** environment and select this repository on `main`. The checkout should contain `AGENTS.md`. If a fresh task does not receive a checkout, report that before using an explicit HTTPS clone of this public repository. Do not confuse a manual checkout or repository bootstrap with native startup discovery.

From any working directory, run:

```bash
bash /absolute/path/to/stickman-b6-production/bootstrap.sh
```

The bootstrap installs the complete original `directing-stickman-videos` skill from pinned upstream commit `7b3edb04625fb4540e148e5d2c6f22355a4244a7`. It keeps Node and Python dependencies project-local, verifies the full skill tree and ten B6 doctor checks, and writes `.stickman-b6-runtime/ready` only on success. Re-running it verifies and reuses a valid install. An existing unmatched or incomplete installation is left untouched and reported as an error. Cold setup needs Git, Bash, Python with venv, Node/npm, FFmpeg/FFprobe, tar, and permitted access to GitHub and the package registries. Use [Start_Skill.md](Start_Skill.md) for the preflight and native smoke test.

Do not commit cached runtimes, production media, narration, or credentials. This repository does not enable any schedule or publish content.
