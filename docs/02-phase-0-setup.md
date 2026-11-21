# Phase 0: Decisions and Setup

**Status:** Complete

## The Goal
Before a single server is plugged in, the foundation of the lab must be built. Phase 0 was about making the architectural decisions, setting up a secure documentation workflow, and defining the rules of engagement. 

If the hardware fails in Phase 1, I can fix it. If the foundation fails in Phase 0, the whole project becomes a liability.

## The Paranoia: Securing the Documentation Split
A security project is documented in two layers, and mixing them up is a recipe for disaster:
1.  **The Private Vault:** Holds everything—IP addresses, serial numbers, budget figures, raw command outputs, and mistakes.
2.  **The Public Repo (this one):** Holds sanitized write-ups, diagrams, and lessons learned.

To enforce this, I set up a private Obsidian vault and this public GitHub repository. But I wanted a hard technical control, not just a policy. I installed `gitleaks` as a pre-commit hook to scan every commit for accidental secrets.

**The "Honest Failure":** During the initial setup, the gitleaks test passed on Windows. But I quickly realized it was a false positive—the test file with the fake password hadn't actually been staged in Git, so gitleaks skipped it entirely. A block test that doesn't verify `git status` proves nothing. After properly staging the file, the hook caught the fake AWS key perfectly.

## The Strategic Pivot: Why the Modem Didn't Move
The original plan called for moving the ISP modem/router combo into the lab room to serve as the outer firewall. However, as I looked at the physical reality of the house, the risks became obvious: moving the coax cable, potentially losing the ISP signal, and disrupting the household internet.

Instead, we made a strategic pivot. The ISP equipment stays where it is. A long Ethernet cable was run to the lab room, and a dedicated Wi-Fi 6E gateway (the "Lab Router") was purchased. This created a cleaner double-NAT topology, isolated the household network from the lab, and meant zero coax cables had to be touched. 

## The Early Tech Hiccups
Setting up the tooling on macOS was a brutal reminder that user-space tools shouldn't run with elevated privileges. The `gitleaks` installation failed twice due to root-owned cache files left behind by a previous `sudo` command. The fix was reclaiming ownership of the cache directories and enforcing a hard rule: **never run pre-commit hooks with `sudo`.**

## The Infrastructure & Inventory
*   **The Budget:** A strict ceiling was set for the entire build to prevent scope creep. 
*   **The Vault:** A password manager was configured with MFA and a physical offline recovery kit was assembled.
*   **The Hardware:** All hardware for Phase 1 was ordered or sourced (including a donated UPS and a label maker). Every hard drive on hand was physically labelled with a unique ID (e.g., `ATL-SSD-1`, `BRK-SSD-1`) and logged in the private inventory to track health and assignment.

## Lessons Learned
*   **Never `sudo` user-space tools.** If a tool needs `sudo` to install, it’s usually a permissions problem, not a requirement.
*   **Redaction is a process, not a scanner.** `gitleaks` catches AWS keys. It does not catch hardware model numbers or internal IP addresses. The human redaction checklist is the real defense.
*   **Start with the end in mind.** Defining the Week 20 success criteria on Day 0 made every subsequent decision (budget, hardware, topology) much easier.