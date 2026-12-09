#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
curl --fail --location --silent --show-error --proto '=https' --max-time 180 'https://github.com/astral-sh/uv/releases/download/0.13.13/uv-x86_64-unknown-linux-gnu.tar.gz' -o "$work/uv-x86_64-unknown-linux-gnu.tar.gz"
printf '%s  %s\n' 'f5721ccf97321af0b405ca7d615a830a332848e3dfb293bcd93e95c829ab37a9' "$work/uv-x86_64-unknown-linux-gnu.tar.gz" | sha256sum --check
mkdir "$work/extracted"
tar -xzf "$work/uv-x86_64-unknown-linux-gnu.tar.gz" -C "$work/extracted"
exe=$(find "$work/extracted" -type f -name 'uv' -print -quit)
test -n "$exe"
chmod u+x "$exe"
"$exe" --version
"$exe" venv --python "$(command -v python3)" --offline "$work/venv"
"$work/venv/bin/python" -c "assert 6 * 7 == 42"
