#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
curl --fail --location --silent --show-error --proto '=https' --max-time 180 'https://github.com/rhysd/actionlint/releases/download/v1.7.12/actionlint_1.7.12_linux_amd64.tar.gz' -o "$work/actionlint_1.7.12_linux_amd64.tar.gz"
printf '%s  %s\n' '8aca8db96f1b94770f1b0d72b6dddcb1ebb8123cb3712530b08cc387b349a3d8' "$work/actionlint_1.7.12_linux_amd64.tar.gz" | sha256sum --check
mkdir "$work/extracted"
tar -xzf "$work/actionlint_1.7.12_linux_amd64.tar.gz" -C "$work/extracted"
exe=$(find "$work/extracted" -type f -name 'actionlint' -print -quit)
test -n "$exe"
chmod u+x "$exe"
"$exe" --version
printf 'name: Fixture\non: push\njobs:\n  demo:\n    runs-on: ubuntu-latest\n    steps:\n      - run: echo hello\n' > "$work/sample.yml"
"$exe" -shellcheck="" -pyflakes="" "$work/sample.yml"
