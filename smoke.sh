#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
python -m venv "$work/venv"
"$work/venv/bin/python" -m pip install --disable-pip-version-check 'graphifyy==0.9.129'
"$work/venv/bin/python" -c 'import importlib.metadata as m; assert m.version("graphifyy") == "0.9.129"'
mkdir "$work/fixture"
printf 'def hello():\n    return 42\n' > "$work/fixture/sample.py"
export GRAPHIFY_BACKEND=none
cd "$work/fixture"
"$work/venv/bin/graphify" extract . --code-only
