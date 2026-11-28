# NEXUS IoT — KiCad CI runner

This runner performs actual KiCad schematic ERC and PCB DRC using `kicad-cli`. It does not generate a schematic or route a board; it checks project files created by the design workflow or supplied by the user.

## Requirements

- KiCad installed with `kicad-cli` available on `PATH`.
- One root schematic (`.kicad_sch`) and one board (`.kicad_pcb`).
- KiCad version whose `sch erc` and `pcb drc` commands support `--exit-code-violations`.

## Run

```bash
./tooling/kicad-ci/run-checks.sh path/to/root.kicad_sch path/to/board.kicad_pcb build/kicad-reports
```

The output directory contains the KiCad version, console logs, ERC report, DRC report and a summary. The script fails closed when violation-aware exit codes are unavailable, rather than reporting a false pass.

## GitHub Actions

Copy `.github/workflows/kicad-checks.yml` into the repository root. Set `PCB_DIR` to the project directory in the workflow. It expects exactly one `.kicad_sch` and one `.kicad_pcb` in that directory; use a separate workflow/job for each board in a multi-board repository.

## Important

A passing ERC/DRC does not establish electrical correctness, datasheet compliance, RF/legal compliance, thermal performance, mechanical fit or physical functionality. Review all reports and run staged bench tests before fabrication or deployment. Do not suppress violations merely to obtain a green CI result.
