# Public-tools v0.0.0.1 — standalone tool catalog

Independent tool workspaces for reproducible, repository-related engineering on standard GitHub-hosted runners. BNAI is optional; the existing tool branches are retained as an implementation choice. Each branch has its own installation manifest. This is a development checkpoint, not an official release or automatic multi-tool installer.

| Branch | Version | Purpose | Evidence at pinned commit |
|---|---|---|---|
| [OpenClaw](https://github.com/vixttha/Public-tools/tree/10d3e82b0813b5482d0e31319bd897cedd4d1198) | 2026.12.6 | AI runtime installation and version probe | [success](https://github.com/vixttha/Public-tools/actions/runs/48279968602) |
| [Graphify](https://github.com/vixttha/Public-tools/tree/d15220392483a04dfcd703101e10b8ab3301186b) | 0.9.129 | Offline code knowledge graph | [success](https://github.com/vixttha/Public-tools/actions/runs/48279815397) |
| [Ripgrep](https://github.com/vixttha/Public-tools/tree/2b2d260948a7f1a1554474bbdc841ea873dd9568) | 16.0.0 | Source search | [success](https://github.com/vixttha/Public-tools/actions/runs/48279558546) |
| [jq](https://github.com/vixttha/Public-tools/tree/c6955fb7334db2417f7c8200500fbffab1194007) | 1.8.2 | JSON processing | [success](https://github.com/vixttha/Public-tools/actions/runs/48279580824) |
| [ast-grep](https://github.com/vixttha/Public-tools/tree/2ccfbb87b9e8b3faf6e690b728e036bf138d30ea) | 0.51.3 | Syntax-aware code search | [success](https://github.com/vixttha/Public-tools/actions/runs/48279613436) |
| [ShellCheck](https://github.com/vixttha/Public-tools/tree/efc5c83073d82562575d8c6fdf3b45f09da8d4e0) | 0.12.0 | Shell static analysis | [success](https://github.com/vixttha/Public-tools/actions/runs/48279979299) |
| [Actionlint](https://github.com/vixttha/Public-tools/tree/2f65750ba04bdd6a7007e636c05dc77c564dae46) | 1.7.12 | Workflow validation | [success](https://github.com/vixttha/Public-tools/actions/runs/48279694793) |
| [Ruff](https://github.com/vixttha/Public-tools/tree/271be1a661dcb6629814f4a20cba432f75aad2a6) | 0.17.6 | Python linting and formatting | [success](https://github.com/vixttha/Public-tools/actions/runs/48279718098) |
| [uv](https://github.com/vixttha/Public-tools/tree/7438506052a2a4b56b09fa097a0582de8202e670) | 0.13.13 | Python environments | [success](https://github.com/vixttha/Public-tools/actions/runs/48279875272) |
| [Pandoc](https://github.com/vixttha/Public-tools/tree/b2ebdcdfb2babae5a620fef30cc0af639d6e56ea) | 3.14 | Document conversion | [success](https://github.com/vixttha/Public-tools/actions/runs/48279908195) |
| [Provenistem](https://github.com/vixttha/Public-tools/tree/b857dd390e0c143a93603081b14512ed826ea176) | 0.0.2.32 | Ideas, features, and project records | not requalified in this expansion |
| [Veraphify](https://github.com/vixttha/Public-tools/tree/24223c54dcb2740dc9047c845d34dbf8caabdfd8) | 0.0.9 preview | Engineering evidence | not requalified in this expansion |
| [Lydite-Test-Vault](https://github.com/vixttha/Public-tools/tree/6e669db59ae3aa268d412dbd3d68024fc7ced138) | pinned starter | Test organization | not requalified in this expansion |
| [Code-Stack](https://github.com/vixttha/Public-tools/tree/16e8b42ae301d4eeca784135ba8cb7b2f286cc16) | 0.0.3.4 | Technology and structure analysis | [Ubuntu and Windows passed](https://github.com/vixttha/Public-tools/actions/runs/48281110747) |

## Use

Clone the individual branch or inspect its pinned installation manifest. For the ten external programs, the smoke script downloads a pinned distribution into a temporary workspace and runs a bounded check; it cleans up afterwards. The smoke workflow is for testing this toolbox, not an arbitrary remote execution interface. For project work, install the needed tool in that project's authorized execution environment using the pinned upstream distribution and digest, where available. OpenClaw and Graphify pin top-level package versions, not the entire transitive dependency graph. OpenClaw's smoke does not run agents, connect model providers or start a gateway.

No private inputs or credentials in public branches, logs or artifacts. Upstream licenses and notices apply. GitHub Actions usage must be related to the production, testing, deployment or publication of the associated software project. Standard public runner use is free subject to GitHub terms and limits. This catalog does not make private-project jobs free or turn GitHub into a general compute service.

README HQ remains pending upstream distribution/authorization reconciliation. Code Stack is a scoped owner-authorized installation, not an official distribution or general redistribution grant. No unrelated tool branch or main is changed by this catalog.

## Product direction and software classification

The owner-approved product vision and three pillars are recorded in [Provenistem](https://github.com/vixttha/Public-tools/tree/b857dd390e0c143a93603081b14512ed826ea176). The default-branch bootstrap and Workspace are design work, not delivered functionality. The current catalog retains 14 installed tools, classifies each by primary and optional secondary categories, capability tags and software kind, and separates 28 future candidates from installed software. README HQ remains separately pending authorization. The initial category vocabulary is extensible; the actual dynamic registry and extension engine are not implemented yet.

| Installed tool | Primary category | Secondary categories |
|---|---|---|
| OpenClaw | AI agents and runtimes | Runtime and package management |
| Graphify | Code intelligence | Architecture visualization |
| Ripgrep | Code intelligence | — |
| jq | Data processing | — |
| ast-grep | Code intelligence | Static analysis |
| ShellCheck | Static analysis | Workflow engineering |
| Actionlint | Workflow engineering | Static analysis |
| Ruff | Static analysis | Code intelligence |
| uv | Runtime and package management | — |
| Pandoc | Documentation | Data processing |
| Provenistem | Project records | Documentation |
| Veraphify | Engineering evidence | Test engineering |
| Lydite-Test-Vault | Test engineering | Engineering evidence |
| Code-Stack | Technology intelligence | Code intelligence |

### Candidate software — not installed

| Candidate | Primary category |
|---|---|
| Semgrep | Security analysis |
| Trivy | Security analysis |
| Gitleaks | Security analysis |
| Playwright | Browser engineering |
| Difftastic | Code intelligence |
| Tree-sitter | Code intelligence |
| SQLite | Data processing |
| FFmpeg | Multimedia |
| ImageMagick | Image processing |
| Blender | 3D engineering |
| Graphviz | Architecture visualization |
| Mermaid CLI | Architecture visualization |
| Hyperfine | Performance analysis |
| pytest | Test engineering |
| MkDocs | Documentation |
| Open Bot | AI agents and runtimes |

Open Bot is tentatively associated with [CopilotKit/OpenBot](https://github.com/CopilotKit/OpenBot); exact identity is unconfirmed. No executable installation or runtime compatibility is asserted. All candidate classification is preliminary.

## Optional AI model and inference runtime candidates

Nine model candidates and three CPU inference runtime candidates, all uninstalled and unqualified. These extend the existing registration/capability design; no additional agent, provider or runtime is mandatory. Models are optional data artifacts, with separate runtime dependencies and exact revision/hash/rights checks before adoption. No weights committed. Use only bounded engineering jobs associated with an authorized software project, not general inference hosting. See [runner specifications](https://docs.github.com/en/actions/reference/runners/github-hosted-runners) and [GitHub terms](https://docs.github.com/en/site-policy/github-terms/github-terms-for-additional-products-and-features).

| Candidate | Category | Source |
|---|---|---|
| Qwen3 0.6B | Language models | [Upstream](https://huggingface.co/Qwen/Qwen3-0.6B-GGUF) |
| Qwen3 1.7B | Language models | [Upstream](https://huggingface.co/Qwen/Qwen3-1.7B-GGUF) |
| Qwen2.5-Coder 1.5B Instruct | Coding models | [Upstream](https://huggingface.co/Qwen/Qwen2.5-Coder-1.5B-Instruct-GGUF) |
| Qwen3.5 2B | Vision and multimodal models | [Upstream](https://huggingface.co/Qwen/Qwen3.5-2B) |
| SmolVLM2 500M Video Instruct | Vision and multimodal models | [Upstream](https://huggingface.co/HuggingFaceTB/SmolVLM2-500M-Video-Instruct) |
| Florence-2 Base | Vision and multimodal models | [Upstream](https://huggingface.co/microsoft/Florence-2-base) |
| ViT Base Patch16 224 | Vision and multimodal models | [Upstream](https://huggingface.co/google/vit-base-patch16-224) |
| all-MiniLM-L6-v2 | Embedding models | [Upstream](https://huggingface.co/sentence-transformers/all-MiniLM-L6-v2) |
| Whisper Tiny | Speech and audio models | [Upstream](https://huggingface.co/openai/whisper-tiny) |
| llama.cpp | AI inference runtimes | [Upstream](https://github.com/ggml-org/llama.cpp) |
| ONNX Runtime | AI inference runtimes | [Upstream](https://github.com/microsoft/onnxruntime) |
| whisper.cpp | AI inference runtimes | [Upstream](https://github.com/ggml-org/whisper.cpp) |

First qualification set: Qwen3 0.6B, Qwen2.5-Coder 1.5B, SmolVLM2 500M, all-MiniLM-L6-v2, Whisper Tiny and their selected runtimes. No CPU timings, task accuracy or resource usage have been measured yet.
