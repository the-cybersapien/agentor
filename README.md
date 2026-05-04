# OpenRouter Delegation Scripts

This is a small local toolkit modeled after the Claude Code limit-saving workflow:
delegate cheap, high-volume analysis to OpenRouter while keeping final edits and judgment local.

## Install

```bash
./setup.sh
. .venv/bin/activate
export OPENROUTER_KEY="your-key"
```

## Single-Binary CLIs (No Python Runtime Needed At Execution Time)

You can compile each script in `bin/` into a standalone binary using PyInstaller:

```bash
./setup.sh
bin/build-binaries
```

This produces:

- `dist/ask-agentor`
- `dist/write-agentor`
- `dist/extract-chat`

Install them into a PATH directory (default: `~/.local/bin`):

```bash
bin/install-binaries
```

By default, installation also upserts a managed `agentor-rules` block in `AGENTS.md` and `CLAUDE.md`.
To skip that behavior:

```bash
INSTALL_SKIP_AGENT_RULES=1 bin/install-binaries
```

You can also run the rule installer directly:

```bash
bin/install-agent-rules
```

Optional custom install directory:

```bash
bin/install-binaries /usr/local/bin
```

After install, they are callable directly from any CLI agent (Codex, Claude, etc.) as long as that agent sees your PATH.

Note: `ask-agentor` and `write-agentor` require `OPENROUTER_KEY` in the runtime environment.

The scripts use OpenRouter's OpenAI-compatible endpoint through the `openai` Python package.

## Scripts

- `bin/ask-agentor`: sends one or more files plus a question to OpenRouter.
- `bin/write-agentor`: generates a new file from a prompt through OpenRouter.
- `bin/extract-chat`: extracts recent messages from JSON or JSONL chat transcripts.

## Examples

```bash
bin/ask-agentor README.md AGENTS.md -q "Summarize the workflow and identify gaps."
bin/write-agentor -p "Write a minimal Python argparse CLI skeleton" -o scratch/cli.py
bin/extract-chat ~/.codex/sessions/example.jsonl --last 25
```

## Environment

- `OPENROUTER_KEY`: required.
- `OPENROUTER_MODEL`: optional, defaults to `kimi-k2.5`.

## CI Builds

GitHub Actions workflow: `.github/workflows/build-binaries.yml`

It builds release artifacts for:

- `linux-amd64`
- `linux-arm64`
- `macos-amd64`
- `macos-arm64`

Each job outputs a tarball and SHA-256 checksum as workflow artifacts.

## OSS Readiness Check

Run locally:

```bash
bin/oss-readiness-check --strict
```

This checks for:

- Required project files (`README.md`, `LICENSE`, workflow, scripts)
- Executable script permissions
- Hardcoded secret patterns
- Banned legacy provider text
- Presence of generated build artifacts
