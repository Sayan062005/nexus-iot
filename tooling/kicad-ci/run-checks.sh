#!/usr/bin/env bash
set -Eeuo pipefail

usage() {
  echo "Usage: $0 <root-schematic.kicad_sch> <board.kicad_pcb> [report-directory]" >&2
  exit 2
}

[[ $# -ge 2 && $# -le 3 ]] || usage
SCHEMATIC="$1"
BOARD="$2"
OUT_DIR="${3:-build/kicad-reports}"

command -v kicad-cli >/dev/null 2>&1 || { echo "ERROR: kicad-cli not found. Install KiCad and ensure kicad-cli is on PATH." >&2; exit 127; }
[[ -f "$SCHEMATIC" ]] || { echo "ERROR: schematic not found: $SCHEMATIC" >&2; exit 2; }
[[ -f "$BOARD" ]] || { echo "ERROR: PCB not found: $BOARD" >&2; exit 2; }

mkdir -p "$OUT_DIR"
VERSION_FILE="$OUT_DIR/kicad-version.txt"
kicad-cli version 2>&1 | tee "$VERSION_FILE"

SCH_HELP="$(kicad-cli sch erc --help 2>&1 || true)"
PCB_HELP="$(kicad-cli pcb drc --help 2>&1 || true)"
if ! grep -q -- '--exit-code-violations' <<<"$SCH_HELP"; then
  echo "BLOCKED: installed KiCad schematic ERC does not advertise --exit-code-violations; cannot fail CI reliably on violations." >&2
  exit 3
fi
if ! grep -q -- '--exit-code-violations' <<<"$PCB_HELP"; then
  echo "BLOCKED: installed KiCad PCB DRC does not advertise --exit-code-violations; cannot fail CI reliably on violations." >&2
  exit 3
fi

set +e
kicad-cli sch erc --exit-code-violations -o "$OUT_DIR/erc.rpt" "$SCHEMATIC" 2>&1 | tee "$OUT_DIR/erc-console.txt"
ERC_STATUS=${PIPESTATUS[0]}
kicad-cli pcb drc --exit-code-violations -o "$OUT_DIR/drc.rpt" "$BOARD" 2>&1 | tee "$OUT_DIR/drc-console.txt"
DRC_STATUS=${PIPESTATUS[0]}
set -e

cat > "$OUT_DIR/summary.txt" <<SUMMARY
KiCad version: $(cat "$VERSION_FILE")
Schematic: $SCHEMATIC
PCB: $BOARD
ERC exit code: $ERC_STATUS
DRC exit code: $DRC_STATUS
Interpretation: exit code 0 means the CLI reported no violations under its configured rules. Review reports and project-specific exclusions before release.
SUMMARY
cat "$OUT_DIR/summary.txt"

if [[ $ERC_STATUS -ne 0 || $DRC_STATUS -ne 0 ]]; then
  echo "FAIL: ERC and/or DRC reported violations. Inspect $OUT_DIR." >&2
  exit 1
fi

echo "PASS: KiCad CLI returned violation-aware success for ERC and DRC. Human engineering review is still required."
