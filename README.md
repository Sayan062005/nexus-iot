# NEXUS IoT

**A multidisciplinary electronics engineering copilot for universal PCB design, embedded systems, RF, power electronics, robotics and hardware validation.**

NEXUS IoT is built to support a wide range of electronics projects—from simple adapter and breakout boards to complex analog, digital, mixed-signal, power, RF, high-speed, FPGA, embedded and industrial designs.

> Current source release: **v0.7.0**. The ChatGPT plugin itself is currently a private user-scoped plugin; this public repository publishes its source files and engineering workflows. Publishing this repository does not make the ChatGPT plugin publicly installable.

## Capabilities

- Universal PCB design workflow across analog, digital, mixed-signal, power, RF, high-speed and embedded domains.
- Requirements, architecture, component research, calculations, BOM, schematic, footprint and layout guidance.
- KiCad project workflow for violation-aware ERC/DRC, BOM/netlist exports, Gerber/drill outputs and STEP export from existing project files.
- ESP32, LoRa/LoRaWAN, sensor intelligence, IoT command-center and robotics specialist workflows.
- Engineering validation, system integration testing, evidence tracking and safety review.

## Repository contents

| Path | Purpose |
|---|---|
| `.codex-plugin/` | Plugin metadata for Codex-compatible packaging |
| `plugin.json` | Plugin manifest and metadata |
| `skills/` | NEXUS specialist engineering workflows |
| `.github/workflows/` | GitHub Actions workflow for KiCad checks |
| `tooling/kicad-ci/` | Local KiCad ERC/DRC runner and instructions |
| `hardware/` | Reserved for actual hardware design projects |
| `firmware/` | Reserved for actual embedded firmware projects |
| `docs/` | Project notes and status |

## Getting started

1. Browse the relevant workflow under `skills/`.
2. Use the NEXUS IoT plugin in ChatGPT if you have access to the private plugin.
3. For PCB work, provide board purpose, supply, interfaces, dimensions, operating environment, target EDA and fabrication constraints.
4. Review designs against manufacturer datasheets and applicable standards.
5. Run KiCad ERC/DRC and the required independent engineering and physical tests before fabrication or deployment.

## KiCad checks

The runner checks an existing root schematic and PCB using `kicad-cli`. It does **not** generate a schematic, route a board or prove electrical correctness.

```bash
./tooling/kicad-ci/run-checks.sh path/to/root.kicad_sch path/to/board.kicad_pcb build/kicad-reports
```

The GitHub Actions workflow expects exactly one root `.kicad_sch` and one `.kicad_pcb` in `hardware/pcb/`. Add a real KiCad project there before expecting the workflow to pass.

## Engineering limitations

- Generated designs are not automatically tested or fabrication-ready.
- ERC/DRC success does not establish electrical correctness, RF compliance, thermal adequacy, mechanical fit or physical functionality.
- Simulation is not a substitute for bench testing.
- High-voltage, mains, high-energy battery, high-current, RF, medical and safety-critical projects require qualified review and appropriate laboratory/compliance testing.
- No certification or regulatory approval is claimed without valid evidence.

See [docs/PROJECT_STATUS.md](docs/PROJECT_STATUS.md) for what is and is not included.

## Plugin

The ChatGPT plugin is maintained separately and is currently private:
[Open NEXUS IoT plugin](https://chatgpt.com/plugins/plugins_6b0ac0a6ac9c8191934bfdc9cba64336)

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Include reproducible steps, source references, tool versions and verification evidence with engineering changes.
