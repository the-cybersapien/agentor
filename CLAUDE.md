# Claude Delegation Notes

Use the agent-neutral rules in `AGENTS.md`.

For large-context reads or draft boilerplate, prefer the local OpenRouter helpers:

```bash
bin/ask-agentor path/to/file.py -q "Summarize this file and flag risks."
bin/write-agentor -p "Generate a small FastAPI health route" -o scratch/health.py
```

<!-- agentor-rules:start -->
## Agentor Tool Rules

- Use `bin/ask-agentor` for broad repo reads and risk-focused summaries.
- Use `bin/write-agentor` for new-file drafting only.
- Avoid applying generated code blindly; validate against current workspace state.
- Require `OPENROUTER_KEY` in the runtime environment.

Example commands:

```bash
bin/ask-agentor src/main.py -q "Summarize design and failure paths"
bin/write-agentor -p "Generate a FastAPI health endpoint" -o scratch/health.py
```
<!-- agentor-rules:end -->
