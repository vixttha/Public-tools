#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
curl --fail --location --silent --show-error --proto '=https' --max-time 180 'https://github.com/BurntSushi/ripgrep/releases/download/16.0.0/ripgrep-16.0.0-x86_64-unknown-linux-gnu.tar.gz' -o "$work/ripgrep-16.0.0-x86_64-unknown-linux-gnu.tar.gz"
printf '%s  %s\n' '165451eaf35f977c0bd6cff1fb93e4fcce0ebd87e90a4b5e976507baf50f4a03' "$work/ripgrep-16.0.0-x86_64-unknown-linux-gnu.tar.gz" | sha256sum --check
mkdir "$work/extracted"
tar -xzf "$work/ripgrep-16.0.0-x86_64-unknown-linux-gnu.tar.gz" -C "$work/extracted"
exe=$(find "$work/extracted" -type f -name 'rg' -print -quit)
test -n "$exe"
chmod u+x "$exe"
"$exe" --version
printf "alpha\nbeta\n" > "$work/sample.txt"
"$exe" -x beta "$work/sample.txt" | grep -Fx beta
