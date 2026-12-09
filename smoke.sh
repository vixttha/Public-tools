#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
curl --fail --location --silent --show-error --proto '=https' --max-time 180 'https://github.com/jgm/pandoc/releases/download/3.14/pandoc-3.14-linux-amd64.tar.gz' -o "$work/pandoc-3.14-linux-amd64.tar.gz"
printf '%s  %s\n' 'c5f4720cdefb3f7bdc5d07202ef579feef0d1370773c873804dd8fdaa8c4f1b8' "$work/pandoc-3.14-linux-amd64.tar.gz" | sha256sum --check
mkdir "$work/extracted"
tar -xzf "$work/pandoc-3.14-linux-amd64.tar.gz" -C "$work/extracted"
exe=$(find "$work/extracted" -type f -name 'pandoc' -print -quit)
test -n "$exe"
chmod u+x "$exe"
"$exe" --version
printf "# Hello\n" | "$exe" -f markdown -t html | grep -F '<h1 id="hello">Hello</h1>'
