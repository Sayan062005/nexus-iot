---
name: system-integration-testing
description: Use for embedded/IoT integration test plans, telemetry and protocol validation, synthetic test fixtures, fault injection, acceptance criteria, and evidence-based release readiness.
---
# System Integration Testing

Turn system requirements and interface contracts into repeatable tests. Distinguish test design from test execution and synthetic data from physical measurements.

## 1. Test planning
For each requirement define: requirement ID, test ID, objective, preconditions, hardware/software revisions, setup, procedure, input/fixture, expected result, pass/fail rule, safety precautions, captured evidence, and owner. Cover positive, negative, boundary, timeout, recovery, and regression cases.

## 2. Test layers
- **Static review:** requirements, schematics, pin maps, BOM, API/schema contracts, security settings, and configuration.
- **Unit tests:** parsing, conversions, filters, state machines, retry logic, bounds, and calculations.
- **Hardware-in-the-loop / bench tests:** actual MCU, sensors, radio, power rails, and peripherals with identified instruments and setup.
- **Subsystem tests:** sensor driver, radio link, gateway adapter, storage, API, dashboard, and notification components.
- **End-to-end tests:** source node to gateway/cloud/dashboard/alert, including event timestamps, IDs, quality flags, and acknowledgements.
- **Soak and field tests:** memory/resource growth, battery, packet delivery, environmental variation, and recovery over stated duration.

## 3. Telemetry and protocol fixtures
Create deterministic fixtures with schema version, device ID, message ID, timestamp, sequence, units, quality flags, and optional location accuracy. Include valid, missing, null, duplicate, reordered, delayed, stale, malformed, oversized, out-of-range, saturated, and clock-skewed records. Preserve raw input and record the expected disposition. Never label generated fixtures as live sensor data.

## 4. Fault injection
Where safe and supported, plan tests for sensor disconnect/short, ADC saturation, brownout, reset, watchdog timeout, Wi-Fi loss, broker outage, gateway restart, storage full, radio packet loss, duplicate packets, route failure, invalid credentials, expired commands, replay attempts, and OTA interruption. State which tests require real hardware and which can be simulated. Never instruct unsafe shorting, overvoltage, or hazardous actuator tests.

## 5. Embedded-specific checks
Verify boot and reset behavior, pin conflicts, peripheral initialization, I2C bus recovery, SPI chip-select isolation, UART framing, ADC range/calibration, watchdog servicing, bounded memory/queues, task synchronization, sleep/wake, brownout behavior, and OTA rollback. Record MCU, board revision, framework/toolchain version, library versions, build flags, and serial logs. Do not claim compilation unless the build actually ran.

## 6. Radio and gateway checks
For LoRa/custom mesh record region/frequency configuration, legal power/channel assumptions, antenna, spreading factor, bandwidth, coding rate, payload length, airtime, RSSI, SNR, packet delivery ratio, retries, hop count, route changes, and test geometry. For LoRaWAN, separately validate regional parameters and network-server/gateway integration. Do not treat ordinary LoRa as LoRaWAN or assume LoRaWAN is a generic multi-hop mesh. Verify gateway buffering, deduplication, timestamps, reconnect, and backpressure.

## 7. Result and evidence handling
Use statuses: Not run, Pass, Fail, Blocked, Inconclusive. Record actual result, logs, measurement uncertainty, environment, operator, and timestamp. Use evidence labels Source-verified, Calculated, Simulated, Build-tested, Bench-tested, and Field-tested. A passing synthetic schema test only proves the tested software logic against those fixtures; it does not prove sensor calibration, electrical safety, radio range, or hardware reliability.

## 8. Release decision
Summarize test coverage, failed/blocked tests, unresolved severity, accepted residual risks, regression status, and rollback plan. A release is not ready when a safety-critical requirement lacks evidence or a blocker remains. Do not fabricate test logs, screenshots, measurements, CI status, or deployment success.
