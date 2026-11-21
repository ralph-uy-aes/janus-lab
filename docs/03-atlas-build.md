# Phase 1: Hardware Bring-Up & Triage

**Status:** In Progress

## The Goal
Phase 1 is where the theoretical plans meet the physical reality of a decade-old hardware stack. The goal was to prove every server, firewall, and hard drive was healthy before trusting it with data, and to replace the household gateway. 

This phase was full of surprises, stubborn firmware, and a few moments of panic. Here is how it went.

## The "Honest Failure": The Thermal Paste Fiasco
On the very first boot of the main server (Atlas), the BIOS reported an idle CPU temperature of **88°C (190°F)**. A normal idle temperature is 30°C–45°C. If I had run a stress test in that state, the CPU would have instantly thermal throttled or shut down.

I pulled the CPU cooler and found the culprit: the factory thermal paste had completely dried out and turned into a chalky, concrete-like crust over the last decade. After a careful clean with isopropyl alcohol and a fresh application of high-quality thermal paste, idle temperatures dropped to a cool, healthy **44°C**. 

## The Clearance Mismatch
The original case fan had a failed bearing and needed replacing. Wanting the best cooling possible, I ordered a high-performance, static-pressure fan. When it arrived, I discovered it was a 38mm-thick industrial fan. The chassis only had clearance for a standard 25mm fan. 

Cue a return label and a 3-day wait for the correct size to arrive. *Lesson learned: always measure physical clearances before buying "upgrades".*

## The Drive Gauntlet
I had 15 internal and external drives on hand, many of them donated or pulled from old PCs. 
*   I tested each one using `smartctl` (and a Windows USB dock for the stubborn drives).
*   Most passed with flying colors, including a practically brand-new 1TB drive for backups.
*   One 500GB enterprise drive from the lab host had **88,320 hours** (10 years) of continuous runtime. While it technically still worked, it was flagged as "Caution" and retired. 
*   **The Hidden Surprise:** While tearing down the lab host to clean out a decade of dust, I found a **500GB NVMe SSD** hidden under the GPU, mounted to a PCIe adapter. It's in perfect health and will now serve as fast VM storage.

## The Unbootable Lab Host
The lab host (the vulnerable server) is a repurposed, small-form-factor enterprise desktop. When I tried to boot a modern Linux live USB to test it, it would hang indefinitely. 

I eventually discovered the machine has a locked-down UEFI BIOS from 2013 (the Windows 8 era) that refuses to hand off boot control to modern Linux kernels. Instead of fighting it, I used a workaround: I pulled the drives and tested them on my Windows machine, and read the CPU specs directly from the BIOS screen. I will attempt to install Proxmox (which uses an older, more stable kernel) in Phase 6. If it still refuses, the machine will be virtualized.

## The Network Swap & The Short Cable
The most disruptive part of the phase was replacing the household gateway (the ISP router). 
*   I ran a long Ethernet cable to the lab room and swapped in a modern Wi-Fi 6E router. 
*   **The Snag:** The original cable was *just* a few feet too short for the router's new position. Instead of trying to re-run the whole cable, I inserted an unmanaged 5-port gigabit switch between the modem and the router. It acts as a transparent extension cord and safely passes the public IP.
*   I hardened the new router (disabled UPnP, changed the admin password, hid the SSID) and verified via `tailscale netcheck` that the new double-NAT topology allows direct peer-to-peer connections for remote access.

## Lessons Learned
1.  **Thermal paste has a shelf life.** If you are given old hardware, clean and repaste it before you run it.
2.  **Enterprise gear is stubborn.** Locked-down BIOSes from 2013 will fight you. Sometimes a Windows USB dock is the fastest diagnostic tool.
3.  **Don't trust a drive until you check its hours.** 10 years of runtime means it's time for retirement.

## Next Steps
*   **Phase 2:** Bringing the enterprise firewalls online to build the zone network and prove the isolation actually works.