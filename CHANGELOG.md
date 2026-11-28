# Changelog

## 0.7.1 — Five-phase engineering lifecycle foundation

- Added hardware verification, circuit simulation, manufacturing release and lifecycle orchestration skills.
- Added verification and risk-register templates, simulation workspace guidance, release manifest and traceability matrix.
- Added a manufacturing-candidate packaging script that requires ERC/DRC reports and core exports, and creates checksums.
- Extended the KiCad export workflow to include pick-and-place position CSV when supported.
- Added a five-phase roadmap with explicit evidence-based definition of done.
- No real board has yet been ERC/DRC checked, simulated, bench-tested or approved for fabrication by this release.

## 0.7.0 — KiCad project workflow foundation

- Added a dedicated KiCad Project Engineer skill for inspecting and working with actual KiCad project files.
- Added a gated release-export script for ERC/DRC, schematic BOM/netlist, Gerbers, drill files and STEP output.
- Manufacturing-candidate exports are blocked when violation-aware ERC or DRC checks fail.
- Clarified that export success is not fabrication approval or physical validation.
