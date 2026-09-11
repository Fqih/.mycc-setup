#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL_SOURCE="${REPO_ROOT}/skills"
GEMINI_DIR="${HOME}/.gemini"
CONFIG_DIR="${GEMINI_DIR}/config"
SKILLS_DIR="${GEMINI_DIR}/skills"

echo "=== Installing Antigravity (AGY) Setup for Fqih ==="

# 1. Ensure directories exist
mkdir -p "${CONFIG_DIR}" "${SKILLS_DIR}" "${REPO_ROOT}/.agents"

# 2. Symlink or copy shared skills into ~/.gemini/skills/
echo "Linking skills to ${SKILLS_DIR}..."
for skill_dir in "${SKILL_SOURCE}"/*; do
  if [[ -d "${skill_dir}" ]]; then
    skill_name="$(basename "${skill_dir}")"
    ln -sfn "${skill_dir}" "${SKILLS_DIR}/${skill_name}"
  fi
done

# 3. Ensure .agents/skills exists in repo root for workspace discovery
ln -sfn "../skills" "${REPO_ROOT}/.agents/skills"

# 4. Install configuration files
echo "Installing configuration files to ${CONFIG_DIR}..."

# mcp_config.json
if [[ ! -f "${CONFIG_DIR}/mcp_config.json" || ! -s "${CONFIG_DIR}/mcp_config.json" ]]; then
  cp "${REPO_ROOT}/agy/mcp_config.json" "${CONFIG_DIR}/mcp_config.json"
  echo "  -> Created ${CONFIG_DIR}/mcp_config.json"
else
  echo "  -> Kept existing ${CONFIG_DIR}/mcp_config.json"
fi

# skills.json
cp "${REPO_ROOT}/agy/skills.json" "${CONFIG_DIR}/skills.json"
echo "  -> Updated ${CONFIG_DIR}/skills.json"

# GEMINI.md and AGENTS.md global rules
cp "${REPO_ROOT}/agy/GEMINI.md" "${CONFIG_DIR}/GEMINI.md"
ln -sfn "${CONFIG_DIR}/GEMINI.md" "${CONFIG_DIR}/AGENTS.md"
echo "  -> Installed ${CONFIG_DIR}/GEMINI.md & AGENTS.md"

# hooks.json
cp "${REPO_ROOT}/agy/hooks.json" "${CONFIG_DIR}/hooks.json"
echo "  -> Installed ${CONFIG_DIR}/hooks.json"

# 5. Repo-level rules
ln -sfn "agy/GEMINI.md" "${REPO_ROOT}/GEMINI.md"
ln -sfn "agy/GEMINI.md" "${REPO_ROOT}/AGENTS.md"

echo ""
echo "=== Installation complete ==="
echo "Total skills linked: $(find "${SKILLS_DIR}" -mindepth 1 -maxdepth 1 -type l -o -type d | wc -l)"
echo "Config dir: ${CONFIG_DIR}"
echo ""
echo "Next steps:"
echo "1. Verify git identity: git config --global user.name (should be Fqih)"
echo "2. Check MCP servers in Antigravity or ~/.gemini/config/mcp_config.json"
echo "3. Launch agy CLI or Antigravity IDE"
