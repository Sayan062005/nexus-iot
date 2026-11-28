# NEXUS IoT

**A multidisciplinary electronics engineering copilot for universal PCB design, embedded systems, RF, power electronics, robotics and hardware validation.**

Current plugin source release: **v0.7.2**. The ChatGPT plugin remains a private user-scoped plugin. This public repository publishes source and engineering workflows; it does not make the plugin publicly installable.

## Five-phase engineering lifecycle

| Phase | Workflow | Main files |
|---|---|---|
| 1. KiCad project engineering | Inspect projects, run ERC/DRC, generate BOM/netlist and manufacturing outputs | `skills/kicad-project-engineer/`, `tooling/kicad-ci/` |
| 2. Hardware verification | Requirements-to-test matrix, safe bring-up, risk register and measurement evidence | `skills/hardware-verification-engineer/`, `templates/verification/` |
| 3. Circuit simulation | SPICE model provenance, analyses, logs and reproducibility | `skills/circuit-simulation-engineer/`, `templates/simulation/` |
| 4. Manufacturing release | Gerber/drill/BOM/CPL/STEP inspection, candidate packaging and human approval | `skills/manufacturing-release-engineer/`, `tooling/kicad-ci/package-candidate.sh` |
| 5. Lifecycle traceability | Revisions, requirement traceability, tests, risks, approvals and release evidence | `skills/engineering-lifecycle-orchestrator/`, `templates/release/` |

See [docs/ROADMAP.md](docs/ROADMAP.md) for current status and definition of done.

## KiCad automation

Run ERC/DRC on an existing project:

```bash
./tooling/kicad-ci/run-checks.sh path/to/root.kicad_sch path/to/board.kicad_pcb build/kicad-reports
```

Run checks and exports:

```bash
./tooling/kicad-ci/build-release.sh path/to/root.kicad_sch path/to/board.kicad_pcb build/kicad-release
```

Package an existing candidate after reviewing the generated files:

```bash
./tooling/kicad-ci/package-candidate.sh build/kicad-release project-name rev-A
```

The scripts do not generate or route a PCB. They require real KiCad files and compatible installed CLI features. Export success is not fabrication approval.

## Engineering limitations

Generated does not mean tested. ERC/DRC does not prove circuit correctness, RF compliance, thermal adequacy, mechanical fit or physical operation. Simulation is not bench testing. A manufacturing candidate is not approval for fabrication. High-voltage, mains, high-energy battery, high-current, RF, medical and safety-critical designs require qualified review and applicable testing.

No completed reference PCB, deployable firmware, physical test result or certification is claimed by this repository.

## Project documents

- [Plugin source README](plugin/README.md)
- [Roadmap](docs/ROADMAP.md)
- [Changelog](CHANGELOG.md)
- [Contributing](CONTRIBUTING.md)

## Plugin

[Open NEXUS IoT in ChatGPT](https://chatgpt.com/plugins/plugins_6b0ac0a6ac9c8191934bfdc9cba64336)
