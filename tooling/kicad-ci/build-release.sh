#!/usr/bin/env bash
# Build engineering reports and manufacturing-candidate exports from an existing KiCad project.
# This script does not generate or route a PCB and does not certify fabrication readiness.
set -Eeuo pipefail

usage() {
  echo "Usage: $0 <root-schematic.kicad_sch> <board.kicad_pcb> [output-directory]" >&2
  exit 2
}
[[ $# -ge 2 && $# -le 3 ]] || usage

SCHEMATIC="$1"
BOARD="$2"
OUT="${3:-build/kicad-release}"
CLI="${KICAD_CLI:-kicad-cli}"

command -v "$CLI" >/dev/null 2>&1 || { echo "ERROR: $CLI not found on PATH" >&2; exit 127; }
[[ -f "$SCHEMATIC" ]] || { echo "ERROR: schematic not found: $SCHEMATIC" >&2; exit 2; }
[[ -f "$BOARD" ]] || { echo "ERROR: board not found: $BOARD" >&2; exit 2; }
mkdir -p "$OUT"/{checks,exports,gerbers,drill}

"$CLI" version | tee "$OUT/kicad-version.txt"
"$CLI" sch erc --help > "$OUT/checks/erc-help.txt" 2>&1 || true
"$CLI" pcb drc --help > "$OUT/checks/drc-help.txt" 2>&1 || true

grep -q -- '--exit-code-violations' "$OUT/checks/erc-help.txt" || {
  echo "BLOCKED: installed KiCad ERC lacks --exit-code-violations; refusing an unreliable pass." >&2
  exit 3
}
grep -q -- '--exit-code-violations' "$OUT/checks/drc-help.txt" || {
  echo "BLOCKED: installed KiCad DRC lacks --exit-code-violations; refusing an unreliable pass." >&2
  exit 3
}

set +e
"$CLI" sch erc --exit-code-violations -o "$OUT/checks/erc.rpt" "$SCHEMATIC" 2>&1 | tee "$OUT/checks/erc-console.txt"
ERC_STATUS=${PIPESTATUS[0]}
"$CLI" pcb drc --exit-code-violations --schematic-parity -o "$OUT/checks/drc.rpt" "$BOARD" 2>&1 | tee "$OUT/checks/drc-console.txt"
DRC_STATUS=${PIPESTATUS[0]}
set -e

cat > "$OUT/checks/summary.txt" <<SUMMARY
KiCad version: $(cat "$OUT/kicad-version.txt")
Schematic: $SCHEMATIC
Board: $BOARD
ERC exit code: $ERC_STATUS
DRC exit code: $DRC_STATUS
SUMMARY

if [[ $ERC_STATUS -ne 0 || $DRC_STATUS -ne 0 ]]; then
  echo "BLOCKED: ERC/DRC reported violations. No manufacturing-candidate exports were created." | tee -a "$OUT/checks/summary.txt"
  exit 1
fi

# Check the command help before invoking version-dependent exporters.
"$CLI" sch export bom --help > "$OUT/checks/bom-help.txt" 2>&1
"$CLI" sch export netlist --help > "$OUT/checks/netlist-help.txt" 2>&1
"$CLI" pcb export gerbers --help > "$OUT/checks/gerbers-help.txt" 2>&1
"$CLI" pcb export drill --help > "$OUT/checks/drill-help.txt" 2>&1
"$CLI" pcb export step --help > "$OUT/checks/step-help.txt" 2>&1

"$CLI" sch export bom -o "$OUT/exports/bom.csv" "$SCHEMATIC"
"$CLI" sch export netlist -o "$OUT/exports/netlist.net" "$SCHEMATIC"
"$CLI" pcb export gerbers --board-plot-params -o "$OUT/gerbers" "$BOARD"
"$CLI" pcb export drill -o "$OUT/drill" "$BOARD"
"$CLI" pcb export step -o "$OUT/exports/board.step" "$BOARD"
# Pick-and-place position output is the assembly-coordinate deliverable (CPL).
if grep -q -- '--format' "$OUT/checks/pos-help.txt" && grep -q -- '--units' "$OUT/checks/pos-help.txt"; then
  "$CLI" pcb export pos --format csv --units mm --side both -o "$OUT/exports/positions.csv" "$BOARD"
else
  echo "WARNING: installed KiCad position exporter lacks expected CSV/mm options; CPL export skipped." >&2
fi

{
  echo "KiCad version: $(cat "$OUT/kicad-version.txt")"
  echo "ERC: PASS (CLI violation-aware exit code 0; report: checks/erc.rpt)"
  echo "DRC: PASS (CLI violation-aware exit code 0; report: checks/drc.rpt)"
  echo "BOM: $(test -s "$OUT/exports/bom.csv" && echo EXPORTED || echo MISSING)"
  echo "Netlist: $(test -s "$OUT/exports/netlist.net" && echo EXPORTED || echo MISSING)"
  echo "Gerber files: $(find "$OUT/gerbers" -type f | wc -l | tr -d ' ')"
  echo "Drill files: $(find "$OUT/drill" -type f | wc -l | tr -d ' ')"
  echo "STEP model: $(test -s "$OUT/exports/board.step" && echo EXPORTED || echo MISSING)"
  echo "Pick-and-place positions: $(test -s "$OUT/exports/positions.csv" && echo EXPORTED || echo SKIPPED_OR_MISSING)"
  echo "STATUS: REVIEW_REQUIRED — exports are not a fabrication approval."
} | tee "$OUT/release-summary.txt"

echo "SUCCESS: checks and requested exports completed. Inspect every output before sending to a fabricator."
