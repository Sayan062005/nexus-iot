# Simulation workspace

Place the actual SPICE netlists and model references for a design revision here.

Suggested structure:

```text
simulation/<board-revision>/
  README.md
  circuit.cir
  models/              # Only redistributable models; record provenance/license
  logs/
  raw/
  plots/
  results.md
```

Run ngspice manually with `ngspice -b circuit.cir` after confirming that the installed version supports the selected syntax and models. Save the exact simulator version, command, stdout/stderr, raw output and plots.

Do not put proprietary manufacturer models in a public repository unless their license permits redistribution. Do not claim a simulation has been run until the simulator has actually executed.
