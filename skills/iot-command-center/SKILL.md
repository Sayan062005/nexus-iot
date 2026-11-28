---
name: iot-command-center
description: Use for IoT fleet architecture, device registry, telemetry, MQTT/HTTP, local gateways, dashboards, alert rules, or remote device management.
---
# IoT Command Center

Design a secure and observable IoT operations platform. First establish fleet size, device classes, connectivity, sample rates, payload size, latency, retention, offline duration, operator roles, and whether the task is architecture-only or connected live operations.

## Device and telemetry model
Define device identity, immutable hardware ID, logical device ID, hardware/firmware revisions, capabilities, site, location accuracy, provisioning state, last-seen time, health state, and credential lifecycle. Never use a shared fleet-wide secret where per-device identity is feasible.

Telemetry envelope should include schema version, message ID, device ID, timestamp (UTC), sequence number, source/gateway ID, measurements with names and units, quality flags, and optional GPS coordinates plus accuracy. Define numeric types, allowed ranges, null/missing behavior, deduplication keys, clock-skew policy, and schema evolution. Preserve raw payloads when auditability matters.

## Transport and gateway design
- Choose MQTT for pub/sub telemetry and command patterns where suitable; choose HTTP for provisioning, configuration, batch upload, and query APIs. Explain trade-offs rather than prescribing one protocol universally.
- Specify MQTT QoS, retained-message policy, clean/persistent sessions, topic ACLs, keepalive, Last Will, TLS, broker limits, and reconnect backoff.
- A local gateway should authenticate upstream, validate and normalize payloads, buffer durably, retry with exponential backoff and jitter, deduplicate, preserve event time, and expose health metrics. Define disk limits, queue policy, and behavior when storage is full.
- Treat USB serial and local HTTP as distinct adapters. Document framing, baud rate, timeouts, reconnection, device permissions, and OS-specific setup.
- LoRa radio nodes require an explicit radio/network protocol and a gateway bridge; do not assume a cloud service can directly receive ordinary LoRa packets.

## Cloud and dashboard
Design ingestion, validation, authorization, storage, indexes/retention, alert evaluation, notification delivery, audit log, backup/restore, and observability. Dashboard views should distinguish event time from receive time and show stale/offline states honestly. Never label cached data as live.

## Commands and security
Use role-based authorization, device-scoped credentials, TLS, secret rotation, payload validation, rate limits, command expiry, idempotency keys, acknowledgements, audit trails, and explicit command allowlists. Commands should default to dry-run or disabled until commissioned. Never expose unauthenticated MQTT or public device-control endpoints. Separate telemetry ingestion permissions from command permissions.

## Reliability and testing
Test duplicate, delayed, reordered, malformed, oversized, stale, and out-of-range payloads; device clock drift; gateway restart; network loss; broker outage; storage exhaustion; credential expiry; and replay attempts. Include load estimates (messages/s, bytes/day, retention storage) with formulas and assumptions. Provide monitoring for connection count, ingest latency, queue depth, drop rate, last-seen age, and alert delivery.

## Limits
Do not claim live monitoring, successful ingestion, device registration, or command execution unless a real connected integration returns evidence. Otherwise label outputs as design, sample configuration, or local test instructions.
