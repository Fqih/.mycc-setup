# Antigravity (AGY) Setup

Mirror konfigurasi global Google Antigravity (`agy`, Antigravity IDE, dan Antigravity 2.0) pada dedicated branch `agy`.

## Apa ini

Konfigurasi native Antigravity yang mengintegrasikan seluruh skill catalog (62 skills), aturan kerja (rules), Model Context Protocol (MCP) servers, lifecycle hooks, dan identity guard milik Fqih.

## Struktur Direktori

```
agy/
├── README.md              # Dokumentasi lengkap setup AGY
├── GEMINI.md              # Global rules (Identity, commit style, scientific-python, security)
├── AGENTS.md              # Symlink ke GEMINI.md untuk auto-discovery
├── mcp_config.json        # Konfigurasi MCP servers (stdio & sse)
├── skills.json            # Manifest deklarasi path pencarian skills
├── hooks.json             # Konfigurasi lifecycle hooks (PreToolUse security gate)
├── command-mapping.md     # Mapping perintah slash Claude/OpenCode ke AGY
├── install.sh             # Installer otomatis untuk Linux (Fedora/Ubuntu)
├── install.ps1            # Installer otomatis untuk Windows 11
└── hooks/
    └── pre-tool-check.py  # Script hook validator untuk memblokir command berbahaya
```

## Surfaces Antigravity yang Didukung

1. **Antigravity CLI (`agy`)**: Terminal TUI interaktif dengan slash commands (`/plan`, `/goal`, `/schedule`, `/browser`, `/tdd`, dll.).
2. **Antigravity IDE**: Standalone AI-first IDE dengan code lenses dan sidebar context.
3. **Antigravity 2.0 Desktop**: Tampilan desktop dengan subagents view, terminal sandbox, dan auxiliary panels.

## Identity Rules (WAJIB & KETAT)

- `user.name`: `Fqih`
- `user.email`: `mhmdfkih21@gmail.com`
- `GitHub`: `Fqih` (capital F)
- **Forbidden Identifiers:** `faqihhakim`, `fqihhakim@student.gunadarma.ac.id`, `faqihhakim@users.noreply.github.com`
- **SINGLE-AUTHOR:** DILARANG KERAS menambahkan trailer `Co-Authored-By:` dari tool AI apa pun (Claude, Anthropic, Gemini, Antigravity, dll.).
- **DILARANG KERAS:** Menambahkan footer atau badge `🤖 Generated with...` pada commit message dan PR description.

## MCP Servers (`mcp_config.json`)

Tersedia di `~/.gemini/config/mcp_config.json`:

| Server | Transport | Target | Keterangan |
|---|---|---|---|
| `jupyter` | stdio (`uvx`) | `http://localhost:8888` | Eksekusi cell notebook, multimodal image output |
| `filesystem` | stdio (`npx`) | `/home/faqihhakim/Project` | Akses workspace filesystem |
| `playwright` | stdio (`npx`) | Chromium | Automasi browser dan E2E testing |
| `github` | stdio (`npx`) | GitHub API | Issues, PRs, repos via `${GITHUB_TOKEN}` |
| `postgres` | stdio (`npx`) | PostgreSQL DB | Query DB via `${DATABASE_URI}` |
| `netlify` | sse (remote) | `netlify-mcp.netlify.app` | Deploy, functions, blobs, database |

## Skills (62 Skills Terpasang)

Semua skill mematuhi format standar `skills/<name>/SKILL.md` dengan frontmatter YAML `name` dan `description` (progressive disclosure: hanya deskripsi yang masuk context sebelum skill diaktifkan):

- **Core Fqih:** `atomic-github-push`, `secret-scan`, `telegram-notify`, `remote-workflow`, `local-ml-gpu`, `audit-workflow`, `document-intelligence`, `natural-writing`, `api-docs`, `dependency-audit`, `sql-patterns`.
- **AI/ML & Data Science:** `ds-workflow`, `notebook-hygiene`, `rag-patterns`, `ml-deployment`, `agent-design`, `llm-engineering`, `eval-harness`, `clickhouse-io`.
- **Fullstack Web:** `fullstack-web`, `backend-patterns`, `frontend-patterns`, `coding-standards`, `docker-patterns`, `tdd-workflow`.
- **Netlify Suite:** `netlify-blobs`, `netlify-config`, `netlify-database`, `netlify-deploy`, `netlify-frameworks`, `netlify-functions`.
- **Engineering & Product Suite:** `skill-router`, `setup-agent-skills`, `grill-with-docs`, `grilling`, `grill-me`, `to-spec`, `to-tickets`, `to-questionnaire`, `implement`, `triage`, `wayfinder`, `prototype`, `research`, `handoff`, `teach`, `diagnosing-bugs`, `wizard`, `wait-what`, `resolving-merge-conflicts`, `domain-modeling`, `codebase-design`, `improve-codebase-architecture`, `writing-for-agents`.
- **Tool Creation Suite:** `mcp-builder`, `skill-creator`, `webapp-testing`.

## Cara Install di Device Baru

### Linux (Fedora 44 / Ubuntu)

```bash
# 1. Clone branch agy
git clone -b agy https://github.com/Fqih/.mycc-setup.git ~/.mycc-setup

# 2. Jalankan installer otomatis
chmod +x ~/.mycc-setup/agy/install.sh
~/.mycc-setup/agy/install.sh

# 3. Verifikasi
git config --global user.name   # harus Fqih
git config --global user.email  # harus mhmdfkih21@gmail.com
ls -la ~/.gemini/skills          # berisi link ke 62 skills
cat ~/.gemini/config/GEMINI.md  # berisi rules global
```

### Windows 11 (PowerShell)

```powershell
# 1. Clone branch agy
git clone -b agy https://github.com/Fqih/.mycc-setup.git $HOME\.mycc-setup

# 2. Jalankan installer PowerShell
powershell -ExecutionPolicy Bypass -File $HOME\.mycc-setup\agy\install.ps1
```

## Penggunaan Sehari-hari dengan `agy`

Jalankan perintah `agy` di direktori workspace mana pun. Antigravity akan otomatis menemukan:
- Rules global dari `~/.gemini/config/GEMINI.md`
- Skills global dari `~/.gemini/skills/`
- MCP servers dari `~/.gemini/config/mcp_config.json`
- Rules spesifik workspace dari `.agents/rules` atau `GEMINI.md` lokal
