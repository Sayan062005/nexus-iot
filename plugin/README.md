# NEXUS IoT v0.7.2

NEXUS IoT is a multidisciplinary electronics engineering copilot for universal PCB design, embedded systems, RF, power electronics, robotics and hardware validation.

## Five-phase engineering lifecycle

1. **KiCad project engineering** — inspect real projects, preserve source files, run violation-aware ERC/DRC and generate BOM, netlist, Gerber, drill, STEP and pick-and-place outputs when the installed KiCad CLI supports them.
2. **Hardware verification** — build requirement-to-test matrices, safe bring-up procedures, risk registers and measurement evidence.
3. **Circuit simulation** — define simulation questions, validate model provenance, run SPICE analyses and retain exact netlists, logs and results.
4. **Manufacturing release** — inspect actual Gerber/drill/BOM/CPL/STEP artifacts, check fabricator capabilities, package candidate outputs and require human approval.
5. **Lifecycle traceability** — track requirements, board revisions, tests, risks, approvals, evidence and immutable release candidates.

## Specialist workflows

- Universal Autonomous PCB Engineer
- PCB Design Assistant
- KiCad Project Engineer
- Hardware Verification Engineer
- Circuit Simulation Engineer
- Manufacturing Release Engineer
- Engineering Lifecycle Orchestrator
- Engineering Validation and System Integration Testing
- ESP32, LoRa, Sensor Intelligence, IoT Command Center and Robotics specialists

## Important engineering limits

NEXUS works with the user's actual project files and the tools available in the execution environment. Skills and scripts do not themselves prove that CAD, simulation or hardware tests have run.

- ERC/DRC success does not prove circuit correctness, RF compliance, thermal adequacy, mechanical fit or physical operation.
- Simulation is not bench testing.
- Export success is not fabrication approval.
- A manufacturing candidate requires independent Gerber/drill inspection, BOM/CPL review, fabricator capability checks and human approval.
- High-voltage, mains, high-energy battery, high-current, RF, medical and safety-critical designs require qualified review and appropriate laboratory/compliance testing.
- NEXUS never claims certification without valid external evidence.

See `docs/ROADMAP.md` and `tooling/kicad-ci/README.md` for reproducible workflows.
