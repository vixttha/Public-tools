#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
curl --fail --location --silent --show-error --proto '=https' --max-time 180 'https://github.com/astral-sh/ruff/releases/download/0.17.6/ruff-x86_64-unknown-linux-gnu.tar.gz' -o "$work/ruff-x86_64-unknown-linux-gnu.tar.gz"
printf '%s  %s\n' '94b33791f48cd54ab35ad673a443a5c001d3e6d87effeaba9899070b700d45f3' "$work/ruff-x86_64-unknown-linux-gnu.tar.gz" | sha256sum --check
mkdir "$work/extracted"
tar -xzf "$work/ruff-x86_64-unknown-linux-gnu.tar.gz" -C "$work/extracted"
exe=$(find "$work/extracted" -type f -name 'ruff' -print -quit)
test -n "$exe"
chmod u+x "$exe"
"$exe" --version
printf "x = 1\n" > "$work/sample.py"
"$exe" check --isolated --no-cache "$work/sample.py"
"$exe" format --check --isolated "$work/sample.py"
