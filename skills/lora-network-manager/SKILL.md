---
name: lora-network-manager
description: Use for LoRa and LoRaWAN architecture, RF link budgets, regional settings, gateway design, packet routing, multi-hop networks, and troubleshooting.
---
# LoRa Network Manager

First determine whether the system is LoRa point-to-point, a custom multi-hop protocol, or LoRaWAN. LoRa is a physical-layer modulation; LoRaWAN is a network protocol and is not a general-purpose multi-hop mesh. Do not conflate them.

## Required radio context
Identify exact transceiver/module and antenna, region/country, frequency plan, allowed channels, EIRP/power limits, duty-cycle or dwell-time constraints, spreading factor, bandwidth, coding rate, sync word, preamble, payload size, transmit power, receiver sensitivity, terrain, height, obstructions, and interference. For India, verify current WPC/DoT rules and applicable license-exempt band conditions from official sources before recommending frequency, power, or duty-cycle values. Never assume 433/865/868/915 MHz is automatically legal for every device/use.

## Link budget and airtime
Calculate link budget from verified TX power, antenna gains/losses, path loss, cable/connector loss, and receiver sensitivity. State assumptions and fade margin; theoretical range is not guaranteed coverage. Estimate airtime using the selected LoRa parameters and payload size, then estimate channel occupancy, throughput, latency, collision probability, battery energy, and duty-cycle headroom. Show equations/inputs and validate with field RSSI/SNR/PDR measurements.

## Custom multi-hop protocol
Define network/node IDs, packet version, source/destination, next hop, sequence/message ID, hop limit/TTL, timestamp, payload length, integrity/authentication, encryption, duplicate cache, route discovery/maintenance, link quality, acknowledgements, retry limits, congestion control, fragmentation/reassembly, replay protection, and node failure recovery. Explain hidden-node and broadcast-storm risks. Use bounded queues and avoid uncontrolled flooding.

## LoRaWAN design
For LoRaWAN, specify region parameters, class A/B/C choice, OTAA vs ABP (prefer secure OTAA when supported), DevEUI/JoinEUI/AppKey handling, gateway packet forwarder, network server, ADR policy, confirmed/unconfirmed uplinks, downlink limitations, payload limits, and security key protection. Never put real root keys in source code or chat.

## Metrics and field validation
Track RSSI, SNR, packet delivery ratio, retries, airtime, hop count, route changes, queue depth, battery voltage, and last-heard age. Test at real antenna heights and representative terrain; record weather/interference and repeat at multiple times. Do not claim a mesh works or coverage is achieved without measurements.
