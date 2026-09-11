# Slash Command Mapping for Antigravity (AGY)

This document maps commands from Claude Code and OpenCode into Antigravity (AGY) native features and skills.

| Legacy Command | Antigravity Mechanism | Skill / Procedure |
|---|---|---|
| `/atomic-push` | Skill on-demand | `atomic-github-push` (Verifies identity, secrets, ruff, commit trailers, push) |
| `/secret-scan` | Skill on-demand | `secret-scan` (Runs gitleaks pipe against staged or whole repo) |
| `/pdf-read` | Skill on-demand | `document-intelligence` (PyMuPDF / python-docx extractor) |
| `/gpu-check` | Skill on-demand | `local-ml-gpu` (ROCm RX 6700S & CUDA GTX 1650 diagnostics) |
| `/experiment-init` | Skill on-demand | `ds-workflow` (Initializes ML experiment dir with MLflow & seed) |
| `/notebook-strip` | Skill on-demand | `notebook-hygiene` (Strips output cells using nbstripout) |
| `/audit-end-sprint` | Skill on-demand | `audit-workflow` (9-dimension audit, GitHub issue filing) |
| `/plan` | Native Slash / Agent | `/plan` native command or planner subagent |
| `/goal` | Native Slash | `/goal` for overnight / long-running autonomous tasks |
| `/schedule` | Native Slash | `/schedule` for background cron or timer tasks |
| `/browser` | Native Slash / MCP | `/browser` or Playwright MCP server |
| `/tdd` | Skill on-demand | `tdd-workflow` (RED -> GREEN -> REFACTOR) |
| `/code-review` | Subagent | Invoke `code-reviewer` or `research` subagent |
| `/setup-pm` | Skill on-demand | `setup-agent-skills` (issue tracking & domain conventions) |
| `/clean_gone` | CLI / Git | `git fetch -p && git branch -vv | grep ": gone]" | awk "{print $1}" | xargs git branch -D` |
| `/update-docs` | Skill / Agent | `api-docs` or `doc-updater` |
| `/update-codemaps` | Skill on-demand | `wayfinder` |
| `/verify` | Skill on-demand | `verification-loop` |
| `/eval` | Skill on-demand | `eval-harness` |
| `/mcp-builder` | Skill on-demand | `mcp-builder` |
| `/skill-creator` | Skill on-demand | `skill-creator` |
