# Stickman B6 Production

Automated animation production using Codex Cloud.

## Bootstrap in Codex Cloud

Use the existing **Stickman B6 Production** environment and select this repository on `main`. The checkout should contain `AGENTS.md`. If a fresh task does not receive a checkout, report that before using an explicit HTTPS clone of this public repository. Do not confuse a manual checkout or repository bootstrap with native startup discovery.

From any working directory, run:

```bash
bash /absolute/path/to/stickman-b6-production/bootstrap.sh
```

The bootstrap installs the complete original `directing-stickman-videos` skill from pinned upstream commit `638c095e301c4836c9d498816b77746dee65510e`. It keeps Node and Python dependencies project-local, verifies the full skill tree and ten B6 doctor checks, and writes `.stickman-b6-runtime/ready` only on success. Re-running it verifies and reuses a valid install. An existing unmatched or incomplete installation is left untouched and reported as an error. Cold setup needs Git, Bash, Python with venv, Node/npm, FFmpeg/FFprobe, tar, and permitted access to GitHub and the package registries. Use [Start_Skill.md](Start_Skill.md) for the preflight and native smoke test.

Do not commit cached runtimes, production media, narration, or credentials. This repository does not enable any schedule or publish content.

Before production, run `bash /absolute/path/to/stickman-b6-production/check-upstream.sh`. This bounded read-only check reports the current upstream HEAD. Only the validated pin is installed. For an existing installation at a different pin, keep that checkout for rollback and bootstrap a separate clean checkout of the validated owner revision.

The pinned upstream skill tree is `644fbdca4c8a6ecab42e7b3c2b48acf81b303700`. For rollback, the previous owner revision `2cabeb9352afed712bb97b6f9e7e80f3fe1a84ad` selects upstream `7b3edb04625fb4540e148e5d2c6f22355a4244a7`. Use the retained working checkout or bootstrap that owner revision in a separate clean directory.
