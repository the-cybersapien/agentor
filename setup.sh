#!/usr/bin/env bash
set -euo pipefail

python3 -m venv .venv
. .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements.txt

echo "Installed OpenRouter delegation scripts."
echo "Run: export OPENROUTER_KEY='your-key'"
echo "Optional: export OPENROUTER_MODEL='kimi-k2.5'"
