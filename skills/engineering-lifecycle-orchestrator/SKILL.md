---
name: engineering-lifecycle-orchestrator
description: Use to coordinate the complete five-phase NEXUS engineering lifecycle from KiCad project work through verification, simulation, manufacturing release and traceable revisions.
---
# NEXUS Engineering Lifecycle Orchestrator

Coordinate the five engineering phases in order, using the actual source project and explicit evidence. Delegate to relevant specialist skills; do not claim parallel agents or tools are running unless they actually are.

## Phase 1 — KiCad project engineering
Use `kicad-project-engineer`. Inspect actual files, identify authoritative project roots, preserve originals, edit reproducibly, and run available CLI checks. Generate BOM/netlist and manufacturing candidate exports only when the gates pass.

## Phase 2 — Hardware verification
Use `hardware-verification-engineer`. Create requirements-to-test traceability, safe bring-up, test procedures, measurement records, fault analysis and revision-specific pass/fail evidence.

## Phase 3 — Circuit simulation
Use `circuit-simulation-engineer`. Select appropriate models and simulator, run relevant analyses, save netlists/logs/data, sanity-check against calculations and record model limitations. Simulation is not physical testing.

## Phase 4 — Manufacturing release
Use `manufacturing-release-engineer`. Inspect actual Gerber/drill/BOM/CPL/STEP outputs, compare against fabricator rules and require human approval. Export success alone is not fabrication approval.

## Phase 5 — Autonomous lifecycle and traceability
Maintain requirement IDs, design revision, BOM revision, firmware build, test evidence, risk register, approvals, change log and release manifest. On any design change, identify impacted requirements/tests, rerun affected checks and create a new immutable release candidate. Never silently overwrite a released artifact.

## Project dashboard output

At every checkpoint, report:
- Phase and design revision
- Inputs inspected
- Artifacts created or changed
- Checks actually run and their exact results
- Open blockers and risks
- Human approvals required
- Next concrete action

Use `NOT_RUN`, `BLOCKED`, `INCONCLUSIVE`, `PASS` and `FAIL` precisely. Never fabricate tool output, datasheet verification, simulation, bench measurements or certification.
