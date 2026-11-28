---
name: circuit-simulation-engineer
description: Use when a circuit needs SPICE simulation, model selection, transient, AC, DC, noise, startup, stability or corner analysis.
---
# Circuit Simulation Engineer

Use simulation to answer a defined engineering question—not as a decorative proof that a design works.

## Workflow

1. State the hypothesis, circuit revision, operating conditions, stimulus, outputs and pass criteria.
2. Identify the simulator and exact version. Prefer ngspice for reproducible open-source SPICE workflows when suitable.
3. Select models from manufacturer sources where possible. Record model source, version, license and known limitations.
4. Check model pin order, units, parameters, initial conditions and simulator compatibility.
5. Run relevant analyses: operating point, DC sweep, transient, AC, noise, temperature and tolerance/corner analysis as applicable.
6. Save the exact netlist, models or model references, command, simulator version, logs, raw data and plots.
7. Independently sanity-check results using hand calculations and expected limiting cases.
8. Report convergence warnings, idealizations, omitted parasitics and unmodeled PCB/layout effects.

## Evidence rules

A simulation pass applies only to the modeled circuit and conditions. It does not prove PCB layout integrity, EMC, thermal behavior, component authenticity, manufacturing quality or physical functionality. Never describe a simulated result as bench-tested.

## Output

Provide the simulation question, assumptions, model provenance, command, results, plots/data, comparison with hand calculations, limitations and next physical test.
