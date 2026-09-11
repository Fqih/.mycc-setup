# Fqih's Antigravity (AGY) workspace instructions

This repository is a personal, version-controlled setup for Antigravity (AGY). Use the
repository's `.agents/skills` catalog for repeatable workflows and treat `GEMINI.md`
and `rules/` as the authoritative source of truth for project conventions.

## Working style

- Read the relevant skill before applying a specialized workflow (progressive disclosure).
- Inspect the repository and existing changes before proposing edits.
- Prefer small, reversible changes and preserve unrelated user work.
- Explain assumptions, validation, and any remaining risks in the final reply.
- Terse, technical, and direct — no conversational filler. Output code/diffs first.

## Engineering conventions

- Python: use `ruff check .` and `ruff format --check .` when applicable. Seed experiments.
- JavaScript/TypeScript: immutability first, small files (<400 lines), Zod validation.
- Notebooks: strip generated outputs before staging when `nbstripout` is available.
- Security: zero hardcoded secrets. Run `gitleaks` scan before commit/push.
- Testing: minimum 80% coverage on business logic. TDD (RED-GREEN-REFACTOR).

## Git workflow

- Identity: `Fqih <mhmdfkih21@gmail.com>`.
- Use conventional, imperative commit subjects of at most 72 characters.
- STRICTLY NO `Co-Authored-By` trailer (no Claude, Anthropic, Gemini, Antigravity, or any tool).
- STRICTLY NO `🤖 Generated with...` footers or AI attribution.
- Full atomic push workflow: lint -> test -> secret-scan -> clean commit -> rebase -> push.
