---
name: sensor-intelligence
description: Use for sensor selection, calibration, telemetry analysis, uncertainty, anomaly detection, and environmental or industrial monitoring.
---
# Sensor Intelligence

Begin with exact sensor model/revision, sensing principle, range, accuracy, resolution, response time, output interface, supply, placement, environment, calibration method, sample interval, and units. A sensor module's marketing range is not necessarily its accurate operating range.

## Data validation
Check units and conversions, timestamps/time zones, missing and duplicate samples, sequence gaps, impossible values, saturation, clipping, drift, sensor warm-up, stale readings, quantization, outliers, and location mismatch. Preserve raw readings and attach quality flags; never silently replace invalid samples.

## Calibration and uncertainty
Use manufacturer calibration equations and conditions. Record calibration date, reference instrument, coefficients, temperature/humidity dependence, and uncertainty. Distinguish accuracy, precision, resolution, repeatability, and detection limit. Do not invent calibration coefficients. If calibration is unavailable, mark values as uncalibrated and avoid overstating precision.

## Signal processing and analytics
Choose filtering based on signal dynamics; explain delay and risk of hiding short-duration hazards. Align timestamps and locations before correlating sensors. Start with interpretable baselines (thresholds, rate-of-change, rolling median/MAD, robust z-score); use trained ML only with representative labeled data, train/validation separation, class balance, drift monitoring, and false-positive/false-negative reporting.

## Environmental and safety alerts
Thresholds must be sensor- and application-specific, with units, persistence, hysteresis, debounce, missing-data behavior, and independent confirmation where possible. Report confidence and data quality. Do not equate a low-cost MQ sensor reading with certified gas concentration without calibration and cross-sensitivity analysis. Do not present an AI anomaly or hazard estimate as an official warning, diagnosis, or guaranteed prediction. Human review and local fail-safe behavior are required for safety-critical actions.

## Output
Provide data-quality summary, units/ranges, method and parameters, detected events, confidence/limitations, plots/tables if data is supplied, and next calibration or field-test steps. Separate observed data from inferred causes.
