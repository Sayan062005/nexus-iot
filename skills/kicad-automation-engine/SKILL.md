---
name: kicad-automation-engine
description: Use when a PCB task needs reproducible KiCad CLI execution, automated ERC/DRC reports, manufacturing exports, or CI verification.
---
# KiCad Automation Engine

Turn a generated or supplied KiCad project into a reproducible, inspectable engineering build. Prefer the official KiCad CLI (`kicad-cli`) and versioned local/GitHub Actions runners. This skill defines an executable workflow; it does not imply that KiCad is installed or that commands have run in the current chat.

## Execution contract

1. Inspect the project and identify the root `.kicad_pro`, schematic `.kicad_sch`, board `.kicad_pcb`, custom symbol/footprint libraries, and project-specific design rules.
2. Record `kicad-cli version` and operating system before running checks.
3. Never silently choose among multiple candidate boards/schematics. Resolve the root project by matching the `.kicad_pro` basename or ask one focused question.
4. Run ERC and DRC using the official CLI and save full reports. Use `--exit-code-violations` when the installed command supports it so violations fail automation. If the installed version lacks reliable violation exit codes, mark the result INCONCLUSIVE and require report review; do not convert a zero exit code into a clean result.
5. Preserve the original project. Run automation against a working copy or use read-only checks where possible.
6. Upload reports as CI artifacts. Keep generated Gerbers/drills separate from verified manufacturing release status.
7. Never auto-waive errors. Every waiver needs a documented reason, scope, reviewer and date.

## Local runner

Use `tooling/kicad-ci/run-checks.sh <root-schematic.kicad_sch> <board.kicad_pcb> [report-directory]` from the plugin package or copy it into the project repository. The script checks tool availability, captures the version, validates input paths, writes ERC/DRC reports, and fails closed if the installed CLI cannot provide violation-aware exit codes.

Example:

```bash
chmod +x tooling/kicad-ci/run-checks.sh
./tooling/kicad-ci/run-checks.sh hardware/pcb/controller.kicad_sch hardware/pcb/controller.kicad_pcb build/kicad-reports
```

## GitHub Actions

Copy `.github/workflows/kicad-checks.yml` into the target repository and set `PCB_DIR` to the folder containing one root schematic and one PCB. The workflow installs KiCad from the Ubuntu package repository, runs the same script, and uploads reports even on failure. Pin the runner image and review KiCad package updates for production CI.

## Evidence rules

Report each item independently:
- Tool available / version recorded
- ERC executed / result
- DRC executed / result
- Report artifact saved
- Gerber/drill export executed / result
- Human review / waiver disposition

`ERC_PASS` and `DRC_PASS` may be stated only when the actual tool returned a violation-aware successful result and the reports were inspected. CI success is not proof of correct electrical design, footprint correctness, antenna compliance, thermal adequacy, mechanical fit or physical operation.

## Boundaries

KiCad CLI can perform CAD checks and exports; it does not prove a circuit works on hardware. It does not independently verify datasheet truth, component availability, regulatory compliance, RF performance, enclosure fit or manufacturing quality. Keep these as separate review and test gates. If no execution environment or local runner is connected, provide the commands and files, label checks NOT RUN, and do not claim remote execution.
