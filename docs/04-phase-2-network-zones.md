# Phase 2: Network Core

**Status:** Complete

## Goal

Build the zone network and **prove** the vulnerable lab can't reach the server or the home network, before any server is installed.

## Design: one firewall, one physical port per zone

| Zone | Contains |
|---|---|
| Home | The admin PC |
| Atlas | The always-on server (not installed yet) |
| Break | The deliberately vulnerable lab |

Each zone gets its **own physical port** on the zone firewall. There are no VLAN tags and no managed switch. If a zone isn't plugged into a port, it can't talk to anything, and the firewall rules decide everything else. Default policy is deny; only the flows in the rule table are allowed.

```
ISP modem -> lab router (gateway) -> zone firewall -> Home | Atlas | Break switch -> Break
```

*(Use the generic public diagram. No addresses, models, or firmware versions.)*

## The Break zone's switch

The lab zone needs several ports but the firewall has one per zone. A second, older enterprise firewall now acts as a Layer 2 switch for the Break zone only. It is unpatched, so it lives only in the lab zone and is never in a trusted path.

Getting it working took longer than the firewall itself:
- The web interface froze, which required a factory reset.
- A mistyped administrator password locked me out, which required a hardware reset.
- Its address collided with the firewall's own interface in that zone, so I moved it.
- Admin access from the Home zone then needed a route.

## Rule table (zone level)

| From | To | Allowed |
|---|---|---|
| Break | Home, Atlas, firewall admin | No |
| Break | Internet | No (denied by default) |
| Atlas | Home, Break | No |
| Home (admin PC only) | Firewall and server admin | Yes |
| Home, Atlas | Internet | Yes |
| Gateway-side Wi-Fi clients | Any zone, firewall WAN | No |

## Test matrix

| Test | From | To | Expected | Result |
|---|---|---|---|---|
| 1 | Break | Home | Blocked | Blocked |
| 2 | Break | Atlas | Blocked | Blocked (see below) |
| 3 | Break | Firewall admin | Blocked | Blocked |
| 4 | Break | Internet | Blocked | Blocked |
| 5 | Atlas | Break | Blocked | Blocked |
| 6 | Atlas, Home | Internet | Allowed | Allowed |
| 7 | Admin PC | Admin interfaces | Allowed | Allowed |
| 8 | Gateway Wi-Fi client | Zones, firewall WAN | Blocked | Blocked |
| 9 | Phone on cellular | Remote access (Tailscale) | Connects | Connects |

## What went wrong: a scan that lied

My first scan from the Break zone to the Atlas zone printed **"Host is up."** That would have meant the firewall was leaking.

I had used `nmap -Pn`. That flag **skips host discovery**, so nmap assumes every target is alive and prints "Host is up" regardless. To check, I scanned an address that doesn't exist. Same answer.

The real result was in the port table: **every port filtered, nothing answering**. The same output appeared for the nonexistent address, so the firewall was silently dropping the traffic.

### How to test isolation without fooling yourself
1. **Run a control.** Scan an address that doesn't exist. If your "result" looks identical, it isn't evidence.
2. **Read the port states**, not the "Host is up" line.
3. **Check the firewall's deny log** for the dropped packets. 
4. **Capture traffic** with Wireshark to show nothing crosses the boundary.
5. **Test both directions**, and test before and after any rule change.

## What's next

Phase 3: the always-on server (virtualization, storage, backups, and a tested restore).