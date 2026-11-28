#!/usr/bin/env bash
# Package existing release outputs; this is an evidence/inventory gate, not a Gerber DFM approval.
set -Eeuo pipefail
usage(){ echo "Usage: $0 <release-directory> <project-name> <revision>" >&2; exit 2; }
[[ $# -eq 3 ]] || usage
SRC="$1"; NAME="$2"; REV="$3"
[[ -d "$SRC" ]] || { echo "ERROR: release directory not found: $SRC" >&2; exit 2; }
for f in checks/erc.rpt checks/drc.rpt checks/summary.txt exports/bom.csv exports/netlist.net; do
  [[ -s "$SRC/$f" ]] || { echo "BLOCKED: missing required artifact $f" >&2; exit 3; }
done
grep -q "ERC exit code: 0" "$SRC/checks/summary.txt" || { echo "BLOCKED: ERC is not recorded as clean" >&2; exit 3; }
grep -q "DRC exit code: 0" "$SRC/checks/summary.txt" || { echo "BLOCKED: DRC is not recorded as clean" >&2; exit 3; }
GERBERS=$(find "$SRC/gerbers" -type f 2>/dev/null | wc -l | tr -d ' ')
DRILLS=$(find "$SRC/drill" -type f 2>/dev/null | wc -l | tr -d ' ')
[[ "$GERBERS" -gt 0 ]] || { echo "BLOCKED: no Gerber files found" >&2; exit 3; }
[[ "$DRILLS" -gt 0 ]] || { echo "BLOCKED: no drill files found" >&2; exit 3; }
[[ -s "$SRC/exports/positions.csv" ]] || { echo "WARNING: no pick-and-place positions.csv; confirm whether the board has assembly data." >&2; }
[[ -s "$SRC/exports/board.step" ]] || { echo "WARNING: no STEP model; mechanical review may be incomplete." >&2; }
OUT="${NAME}-${REV}-MANUFACTURING-CANDIDATE"
OUT_DIR="$(pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/$OUT"
cp -a "$SRC/." "$TMP/$OUT/"
(
  cd "$TMP/$OUT"
  find . -type f ! -name SHA256SUMS -print0 | sort -z | xargs -0 sha256sum > SHA256SUMS
  cat > RELEASE-STATUS.txt <<STATUS
STATUS: MANUFACTURING_CANDIDATE — NOT APPROVED FOR FABRICATION
Project: $NAME
Revision: $REV
Gerber files: $GERBERS
Drill files: $DRILLS
Human review required: Gerber/drill viewer inspection, BOM/MPN review, fabricator capability check, stack-up/impedance review where applicable, and signed approval.
STATUS
)
if command -v zip >/dev/null 2>&1; then
  (cd "$TMP" && zip -qr "$OUT_DIR/$OUT.zip" "$OUT")
  echo "Created $OUT_DIR/$OUT.zip"
else
  echo "ERROR: zip utility unavailable; no archive created." >&2
  exit 127
fi
