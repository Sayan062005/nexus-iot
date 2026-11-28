# NEXUS IoT — Five-phase engineering roadmap

## Phase 1 — KiCad project engineering
**Foundation added in v0.7.x:** project inspection workflow, violation-aware ERC/DRC runner, BOM/netlist, Gerber/drill, STEP and position-file export workflow. Next: test against a real reference project and add structured project parsing/editing.

## Phase 2 — Hardware verification
**Foundation added:** verification and risk-register templates plus a dedicated verification skill. Next: build a small reference board and publish safe bring-up measurements with instrument and revision evidence.

## Phase 3 — Circuit simulation
**Foundation added:** dedicated simulation workflow and a reproducible workspace layout. Next: add a validated ngspice example circuit and CI execution on a supported runner; do not claim simulation results until run.

## Phase 4 — Manufacturing release
**Foundation added:** manufacturing-release skill and candidate package/checksum script. Next: independently inspect actual Gerber/drill files, BOM/CPL and STEP against a selected fabricator's rules and record reviewer approval.

## Phase 5 — Autonomous lifecycle and traceability
**Foundation added:** lifecycle orchestrator, release manifest and requirement traceability template. Next: connect revision changes to impacted tests and require explicit human release approval.

## Definition of done

A phase is complete only when its artifacts are exercised on a real revision, the exact tools/versions and results are retained, known limitations are documented, and an independent reviewer can reproduce the result. Skills and scripts alone are not evidence of a validated hardware product.
