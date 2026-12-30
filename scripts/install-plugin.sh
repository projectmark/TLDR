#!/usr/bin/env bash
# Installeert of synchroniseert de TL;DR Antigravity-plugin naar ~/.gemini/config/plugins/tldr.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
DEST_DIR="${1:-${HOME}/.gemini/config/plugins/tldr}"

MANIFEST_PATH="${SOURCE_ROOT}/plugin.json"
if [[ ! -s "${MANIFEST_PATH}" ]]; then
  echo "Fout: plugin.json ontbreekt of is leeg in ${SOURCE_ROOT}" >&2
  exit 1
fi

INCLUDE_ITEMS=(
  "plugin.json"
  "README.md"
  "README.en.md"
  "LICENSE"
  "assets"
  "rules"
)

mkdir -p "${DEST_DIR}"

for item in "${INCLUDE_ITEMS[@]}"; do
  src="${SOURCE_ROOT}/${item}"
  dst="${DEST_DIR}/${item}"

  if [[ ! -e "${src}" ]]; then
    continue
  fi

  rm -rf "${dst}"
  cp -R "${src}" "${dst}"
done

# Verwijder oude top-level onderdelen die niet meer in INCLUDE_ITEMS staan (zoals scripts/)
for existing in "${DEST_DIR}"/*; do
  [[ -e "${existing}" ]] || continue
  base="$(basename "${existing}")"
  keep=false
  for item in "${INCLUDE_ITEMS[@]}"; do
    if [[ "${base}" == "${item}" ]]; then
      keep=true
      break
    fi
  done
  if [[ "${keep}" == false ]]; then
    rm -rf "${existing}"
  fi
done

echo "Antigravity-plugin TL;DR geïnstalleerd in:"
echo "  ${DEST_DIR}"
echo "Tip: open Customizations/Plugins in Antigravity of herstart de app als de plugin nog niet zichtbaar is."
