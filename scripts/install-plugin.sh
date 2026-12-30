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

# Verwijder oude top-level onderdelen (inclusief verborgen mappen) die niet meer in INCLUDE_ITEMS staan
shopt -s dotglob nullglob
for existing in "${DEST_DIR}"/*; do
  [[ -e "${existing}" ]] || continue
  base="$(basename "${existing}")"
  if [[ "${base}" == "." || "${base}" == ".." ]]; then
    continue
  fi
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
shopt -u dotglob nullglob

DISPLAY_NAME="$(sed -n 's/.*"displayName"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "${MANIFEST_PATH}" | head -n 1)"
VERSION="$(sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "${MANIFEST_PATH}" | head -n 1)"
DISPLAY_NAME="${DISPLAY_NAME:-TL;DR}"

if [[ -n "${VERSION}" ]]; then
  echo "Antigravity-plugin '${DISPLAY_NAME}' (${VERSION}) geïnstalleerd in:"
else
  echo "Antigravity-plugin '${DISPLAY_NAME}' geïnstalleerd in:"
fi
echo "  ${DEST_DIR}"
echo "Tip: open Customizations/Plugins in Antigravity of herstart de app als de plugin nog niet zichtbaar is."
