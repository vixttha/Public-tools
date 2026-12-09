#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
curl --fail --location --silent --show-error --proto '=https' --max-time 180 'https://github.com/koalaman/shellcheck/releases/download/v0.12.0/shellcheck-v0.12.0.linux.x86_64.tar.gz' -o "$work/shellcheck-v0.12.0.linux.x86_64.tar.gz"
printf '%s  %s\n' '11b3672390576d2dc9d7172d52d51a90f917100b07e0f840a1a96bcc6bc9294e' "$work/shellcheck-v0.12.0.linux.x86_64.tar.gz" | sha256sum --check
mkdir "$work/extracted"
tar -xzf "$work/shellcheck-v0.12.0.linux.x86_64.tar.gz" -C "$work/extracted"
exe=$(find "$work/extracted" -type f -name 'shellcheck' -print -quit)
test -n "$exe"
chmod u+x "$exe"
"$exe" --version
cat > "$work/sample.sh" <<'FIXTURE'
#!/bin/sh
printf '%s\n' hello
FIXTURE
"$exe" "$work/sample.sh"
