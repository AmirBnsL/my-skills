#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENTS_SKILLS_DIR="${HOME}/.agents/skills"
GEMINI_SKILLS_DIR="${HOME}/.gemini/config/skills"

mkdir -p "${AGENTS_SKILLS_DIR}"

for skill_dir in "${REPO_DIR}"/skills/*/; do
  [ -f "${skill_dir}SKILL.md" ] || continue
  name="$(basename "${skill_dir}")"
  target="${skill_dir%/}"

  ln -sfn "${target}" "${AGENTS_SKILLS_DIR}/${name}"
  echo "linked ${AGENTS_SKILLS_DIR}/${name} -> ${target}"

  if [ -d "${GEMINI_SKILLS_DIR}" ]; then
    ln -sfn "../../../.agents/skills/${name}" "${GEMINI_SKILLS_DIR}/${name}"
    echo "linked ${GEMINI_SKILLS_DIR}/${name} -> ../../../.agents/skills/${name}"
  fi
done
