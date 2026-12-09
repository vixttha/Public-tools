# ShellCheck

Shell script static analysis. Independent Public-tools BNAI Layer 1 workspace.

- Upstream: https://github.com/koalaman/shellcheck/tree/5e068a5700cfc7e21db525029ec393626d36fbd4
- Version: v0.12.0
- Distribution: exact upstream Linux archive, downloaded on demand; no binary redistribution.
- License: original upstream terms and notices apply (see upstream source and archive).

Run `bash smoke.sh` on Ubuntu x86_64. It downloads the pinned asset, validates SHA-256, runs version and synthetic behavior checks, and cleans its temporary workspace. For real engineering use, obtain the same asset and verify the manifest digest before executing it in a separate authorized workspace. No credentials, private inputs, arbitrary workflow commands or background service. Only project-related CI tasks. Read actual Actions results before asserting qualification.

Upgrade by reviewing a new exact release and digest; preserve branch history.
