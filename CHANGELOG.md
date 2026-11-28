# Changelog

## 0.7.0 — KiCad project workflow foundation

- Added a dedicated KiCad Project Engineer skill for inspecting and working with actual KiCad project files.
- Added a gated release-export script for ERC/DRC, schematic BOM/netlist, Gerbers, drill files and STEP output.
- Manufacturing-candidate exports are blocked when violation-aware ERC or DRC checks fail.
- Clarified that export success is not fabrication approval or physical validation.
