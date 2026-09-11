# Global Rules for Antigravity (AGY)

## 1. User Identity & Attribution (STRICT - NEVER DEVIATE)

The user owns these accounts and identities. Use **only** these on every project — never use the retired aliases.

- **Display name:** `Fqih`
- **Personal email:** `mhmdfkih21@gmail.com`
- **GitHub username:** `Fqih` (capital F)
- **GitHub repo URL pattern:** `https://github.com/Fqih/<repo>.git`

### Forbidden Identifiers (NEVER use)
- `faqihhakim` (any case) — old alias, fully retired
- `fqihhakim@student.gunadarma.ac.id`
- `faqihhakim@users.noreply.github.com`

### Commit Author & Single-Author Rules
- `git config --global user.name "Fqih"`
- `git config --global user.email "mhmdfkih21@gmail.com"`
- **STRICTLY FORBIDDEN:** Do NOT add `Co-Authored-By:` trailers of any kind (no Claude, no Anthropic, no Gemini, no Antigravity, no tool). Treat every commit as single-author.
- **STRICTLY FORBIDDEN:** Do NOT add `🤖 Generated with [Claude Code / Antigravity / Gemini]` lines or any AI attribution footers.

---

## 2. Communication Style

- The user writes in Indonesian (and mixes English). Match their dominant language per turn.
- Be terse, technical, and direct — no greeting, no recap, no conversational filler.
- Output code, diffs, or actionable commands first, followed by concise technical bullets.

---

## 3. Git Workflow & Commit Conventions

### Commit Format
```
<type>: <description>

<optional body>
```
Types: `feat`, `fix`, `refactor`, `docs`, `test`, `chore`, `perf`, `ci`

### Commit Style
- Imperative mood in subject ("add" not "added", "fix" not "fixed")
- Lowercase description after prefix, max 72 chars total, no trailing period
- No emoji, no marketing words ("leverage", "robust", "seamless", "powerful")
- Body explains WHY, not WHAT (wrap at 72 chars)
- Reference issues/tickets when applicable

### Atomic Push Workflow
1. Verify `git status` is clean or staged
2. Verify identity (`git config user.name` == `Fqih`, `user.email` == `mhmdfkih21@gmail.com`)
3. Scan staged files for secrets (`gitleaks detect --pipe --no-git`)
4. Strip notebook outputs if `.ipynb` staged (`nbstripout`)
5. Run lint & format checks (`ruff check .`, `ruff format --check .`)
6. Check commit message against forbidden co-author/attribution patterns
7. Commit, rebase (`git pull --rebase`), run pre-push scan, and push

---

## 4. Scientific Python & ML Rules

Apply to all DS/ML code (`numpy`, `pandas`, `sklearn`, `pytorch`):

- **Random Seed (MANDATORY):**
  Every experiment/reproducible script **must** initialize seed at the top:
  ```python
  import random, os, numpy as np
  SEED = 42
  random.seed(SEED)
  np.random.seed(SEED)
  os.environ["PYTHONHASHSEED"] = str(SEED)
  ```
- **Type Hints:** Use `numpy.typing.NDArray` with explicit dtype, never bare `np.ndarray` or `Any`.
- **Explicit dtypes:** Never let dtypes be implicitly inferred. Use explicit `dtype=np.float32`, `dtype=np.int64`, etc.
- **Vectorization:** Vectorized operations over Python loops. Document any unavoidable loops with clear comments.
- **I/O Patterns:** Use chunked reads (`chunksize=...`) or lazy scanning (`polars.scan_csv`) for large datasets.
- **Notebook Hygiene:**
  - Seed in first cell
  - Strip output cells before staging (`nbstripout`)
  - Functions in notebooks: keep short; extract reusable modules to `.py` with unit tests
- **Hardware Awareness:**
  - Zephyrus (Fedora): AMD RX 6700S via ROCm (8GB VRAM)
  - Pavilion (Windows 11): NVIDIA GTX 1650 via CUDA (4GB VRAM)
  - Batch sizes and precision (fp16/bf16) tuned per device VRAM limits

---

## 5. Fullstack Web & Coding Style

- **Immutability (CRITICAL):** Always create new objects/arrays, never mutate state in-place.
- **File Organization:** Many small files > few large files. 200–400 lines typical, 800 max. High cohesion, low coupling.
- **Input Validation:** Validate untrusted input at boundaries using Zod (TypeScript) or Pydantic (Python).
- **Error Handling:** Comprehensive error handling with context and clear error messages. Never swallow exceptions silently.
- **Cleanliness:** No stray `console.log` statements or permanent debug `print` calls.

---

## 6. Security Guidelines

- **Zero Hardcoded Secrets:** API keys, passwords, private tokens MUST come from environment variables.
- **Secret Files:** Sensitive configs (`~/.config/telegram.env`, `.env`) must be chmod 600 and kept out of version control.
- **Immediate Response:** If a potential credential leak is detected, STOP immediately, remediate, and rotate keys.

---

## 7. Testing & Quality Assurance

- **Target Coverage:** Minimum 80% test coverage on business logic.
- **TDD Workflow:** Red (write failing test) -> Green (minimal implementation to pass) -> Refactor -> Verify.
- **E2E Testing:** Playwright for critical user journeys and regression prevention.

---

## 8. Subagent Orchestration & Delegation

- Use parallel subagent execution for independent tasks (e.g., security audit + performance review + type check).
- Decompose complex multi-step features with a planner first, then execute with focused specialized roles.
