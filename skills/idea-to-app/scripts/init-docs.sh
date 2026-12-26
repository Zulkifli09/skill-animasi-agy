#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${1:-.}"
FEATURE_SLUG="${2:-001-mvp}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATES_DIR="${SCRIPT_DIR}/../templates"

DOCS_DIR="${TARGET_DIR}/docs"
SPEC_DIR="${DOCS_DIR}/specs/${FEATURE_SLUG}"
ADR_DIR="${DOCS_DIR}/adr"

mkdir -p "${SPEC_DIR}" "${ADR_DIR}"

copy_if_missing() {
  local src="$1"
  local dst="$2"
  if [[ ! -f "${dst}" ]]; then
    cp "${src}" "${dst}"
    echo "Created: ${dst}"
  else
    echo "Skipped (exists): ${dst}"
  fi
}

copy_if_missing "${TEMPLATES_DIR}/CONSTITUTION.md" "${DOCS_DIR}/CONSTITUTION.md"
copy_if_missing "${TEMPLATES_DIR}/ARCHITECTURE.md" "${DOCS_DIR}/ARCHITECTURE.md"
copy_if_missing "${TEMPLATES_DIR}/SPEC.md"         "${SPEC_DIR}/spec.md"
copy_if_missing "${TEMPLATES_DIR}/PLAN.md"         "${SPEC_DIR}/plan.md"
copy_if_missing "${TEMPLATES_DIR}/TASKS.md"        "${SPEC_DIR}/tasks.md"

echo ""
echo "Docs scaffold ready at: ${DOCS_DIR}"
