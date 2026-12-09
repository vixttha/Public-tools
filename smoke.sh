#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export HOME="$work/home"
mkdir -p "$HOME"
export OPENCLAW_STATE_DIR="$work/state"
export OPENCLAW_CONFIG_PATH="$work/config.json"
export OPENCLAW_DISABLE_AUTO_UPDATE=1
npm install --prefix "$work/runtime" --no-audit --no-fund --allow-scripts=openclaw openclaw@2026.12.6
node -e 'const p=require(process.argv[1]); if(p.version!=="2026.12.6") process.exit(1)' "$work/runtime/node_modules/openclaw/package.json"
"$work/runtime/node_modules/.bin/openclaw" --version
