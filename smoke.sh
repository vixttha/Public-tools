#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
curl --fail --location --silent --show-error --proto '=https' --max-time 180 'https://github.com/ast-grep/ast-grep/releases/download/0.51.3/app-x86_64-unknown-linux-gnu.zip' -o "$work/app-x86_64-unknown-linux-gnu.zip"
printf '%s  %s\n' '22803eb0c5bf83164fb7fd76d4721d355ecf0c8466ef47342c1ec7d80897ca47' "$work/app-x86_64-unknown-linux-gnu.zip" | sha256sum --check
mkdir "$work/extracted"
unzip -q "$work/app-x86_64-unknown-linux-gnu.zip" -d "$work/extracted"
exe=$(find "$work/extracted" -type f -name 'ast-grep' -print -quit)
test -n "$exe"
chmod u+x "$exe"
"$exe" --version
printf "print(123)\n" > "$work/sample.py"
"$exe" run --lang python --pattern 'print($A)' "$work/sample.py" | grep -F "print(123)"
