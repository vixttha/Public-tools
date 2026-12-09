# OpenClaw

Optional AI agent runtime; install and version smoke only. No gateway, daemon, onboarding, model calls, credentials or delegated agents. Real use requires separate authorized host and model access; this does not activate OpenClaw inside ChatGPT.

BNAI Layer 1 dedicated workspace. Upstream: https://github.com/openclaw/openclaw/tree/d2bdde99bd3e4ff2907e70c001901982f83492ce. Install: `openclaw@2026.12.6`. License: MIT; upstream distribution notices apply. Package files are fetched on demand rather than republished. The top-level package version is pinned; dependency resolution is not fully locked.

Run `bash smoke.sh` with the runtime specified in the workflow. Verify the actual run before claiming qualification. No private inputs, arbitrary command workflow, secret forwarding or background services. GitHub Actions is for repository-related qualification and development, not general-purpose compute. Upgrade through reviewed revision changes; retain branch history.
