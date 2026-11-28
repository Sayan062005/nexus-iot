# Contributing to NEXUS IoT

Thanks for contributing. Keep changes reproducible, technically grounded and clear about validation status.

## Before submitting

- Describe the problem, supported board/domain and intended users.
- Cite manufacturer datasheets, reference designs or standards for critical claims.
- Include exact component manufacturer and MPN where relevant.
- State assumptions, operating limits and unresolved risks.
- Distinguish generated, calculated, simulated, build-tested, ERC/DRC-run, bench-tested and field-tested results.
- Never include credentials, API keys, Wi-Fi passwords, private keys or personal data.

## PCB and hardware contributions

Include editable source files, library provenance/licensing, fabrication constraints, BOM, design rules and verification reports where applicable. Do not label a design fabrication-ready without reviewing the actual manufacturing outputs and all required checks.

## Firmware contributions

Include board and MCU revision, toolchain/framework version, dependency versions, build instructions, pin map and test evidence. Keep secrets out of source control; provide an `.env.example` or configuration template when needed.

## Pull requests

Keep each pull request focused. Explain how to reproduce checks and list tests that were not run.
