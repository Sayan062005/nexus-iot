# NEXUS IoT — KiCad automation

This directory contains repeatable checks for existing KiCad projects.

## ERC/DRC only

```bash
./tooling/kicad-ci/run-checks.sh path/to/root.kicad_sch path/to/board.kicad_pcb build/kicad-reports
```

## Checks plus engineering release exports

```bash
./tooling/kicad-ci/build-release.sh path/to/root.kicad_sch path/to/board.kicad_pcb build/kicad-release
```

The release script runs violation-aware ERC and DRC (including schematic parity), then exports BOM, schematic netlist, Gerbers, Excellon drill files and a STEP model. Exports are created only when ERC and DRC return success.

The script checks command availability and stores the KiCad version, help output, reports and release summary. It is designed to fail closed if the installed KiCad does not support the required violation-aware checks.

**Important:** this workflow operates on an existing schematic and PCB. It does not generate a circuit, route a board, prove datasheet correctness, validate impedance/thermal/mechanical performance, or certify fabrication readiness. Inspect all outputs and obtain qualified engineering review before manufacturing.
