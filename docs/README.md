# Janus Lab Documentation

This folder contains the public build log for Janus Lab. 

Raw notes, terminal outputs, and specific hardware serials stay locked in a private vault. The documents here are carefully rewritten for a reader who wasn't there, focusing on the methodology, the architecture, and the lessons learned (including the mistakes).

## The Write-Ups

*   **[00-Architecture](00-architecture.md)**: The network design, the zone isolation rules, and the target diagram.
*   **[01-Hardware Inventory](01-hardware-inventory.md)**: The sanitized list of hardware used for Atlas, Break, and the network core.
*   **[02-Phase 0: Decisions and Setup](02-phase-0-setup.md)**: The paranoia of securing the documentation split, choosing the gateway topology, and surviving the `sudo` cache failures.
*   **[03-Phase 1: Hardware Bring-Up](03-phase-1-atlas-build.md)**: The thermal paste fiasco, the fan clearance mismatch, the unbootable lab host, and the network gateway swap.
*   **[04-Phase 2: Network Core](04-phase-2-network-zones.md)**: The zone design, the isolation test matrix, and the `nmap -Pn` false positive.

## The Methodology

Each phase write-up is published *after* the phase's "done when" test passes. They follow a consistent outline inspired by the project's post template:

1.  **The Goal:** What we were trying to achieve in one sentence.
2.  **The Design Choice:** Why we chose a specific path (and what alternative we rejected).
3.  **What Was Done:** The physical and technical execution.
4.  **How It Was Tested:** The commands, the metrics, and the proof.
5.  **What Went Wrong:** The honest failures and the fixes.
6.  **What's Next:** The handoff to the next phase.

## Publishing Rules

- **No sensitive data:** No IP addresses, hostnames, MAC addresses, serial numbers, or firmware versions.
- **Rewritten, not copied:** Content is derived from the private vault, not pasted from it.
- **Remediated first:** Findings are published only *after* they are fixed and retested.