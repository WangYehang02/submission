#!/usr/bin/env bash
# Build anonymous_fmgad_supplementary.zip from the repository root without altering source code.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT_ZIP="${ROOT}/anonymous_fmgad_supplementary.zip"

cd "${ROOT}"
rm -f "${OUT_ZIP}"

# Include only regular files; exclude VCS, artifacts, internal/dev trees, caches, weights, logs.
find . -type f \
  ! -path './anonymous_fmgad_supplementary.zip' \
  ! -path './.git/*' \
  ! -path './results/*' \
  ! -path './models/*' \
  ! -path './outputs/*' \
  ! -path './docs/internal/*' \
  ! -path './scripts/dev/*' \
  ! -path '*/__pycache__/*' \
  ! -name '*.pt' \
  ! -name '*.pth' \
  ! -name '*.log' \
  -print \
  | zip -X -@ "${OUT_ZIP}"

echo "Wrote ${OUT_ZIP}"
