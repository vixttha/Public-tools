#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
curl --fail --location --silent --show-error --proto '=https' --max-time 180 'https://github.com/jqlang/jq/releases/download/jq-1.8.2/jq-linux-amd64' -o "$work/jq-linux-amd64"
printf '%s  %s\n' 'b1c22172dd303f3be49e935aa56aa48a8b7a46e0bc838b4997d3bb451495870f' "$work/jq-linux-amd64" | sha256sum --check
mkdir "$work/extracted"
cp "$work/jq-linux-amd64" "$work/extracted/jq"
exe=$(find "$work/extracted" -type f -name 'jq' -print -quit)
test -n "$exe"
chmod u+x "$exe"
"$exe" --version
printf '{"answer":42}\n' | "$exe" -e '.answer == 42'
