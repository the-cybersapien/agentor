# Agent Delegation Rules

This workspace includes small OpenRouter helpers for low-cost, high-volume tasks.

## Setup

```bash
./setup.sh
. .venv/bin/activate
export OPENROUTER_KEY="your-key"
```

Optional:

```bash
export OPENROUTER_MODEL="kimi-k2.5"
```

## Use OpenRouter For

- Bulk file reading and summarization.
- First-pass code review over many files.
- Boilerplate generation and draft scaffolding.
- Condensing long chat transcripts before continuing work.

## Keep Locally

- Final implementation decisions.
- Security-sensitive review.
- Applying edits to existing source files.
- Commands that mutate the repo or environment.
- Tasks requiring exact current workspace state after recent edits.

## Commands

```bash
bin/ask-agentor path/to/file.py -q "Find likely bugs and missing edge cases."
bin/write-agentor -p "Create a pytest fixture for a temporary SQLite DB" -o scratch/fixture.py
bin/extract-chat transcript.jsonl --last 30
```

`write-agentor` refuses to overwrite existing files unless `--force` is passed.

<!-- agentor-rules:start -->
## Agentor Tool Rules

- Prefer `bin/ask-agentor` for bulk context summarization and first-pass review.
- Prefer `bin/write-agentor` for generating draft files and boilerplate.
- Keep final edit decisions local; use generated output as a draft.
- Ensure `OPENROUTER_KEY` is set before agentor commands are used.

Example commands:

```bash
bin/ask-agentor path/to/file.py -q "Identify likely bugs and edge cases"
bin/write-agentor -p "Generate a minimal CLI parser" -o scratch/cli.py
```
<!-- agentor-rules:end -->
