# Runbook: Network Isolation Tests

Run this matrix after any network change to prove that the vulnerable lab (Break) cannot reach the stable server (Atlas) or the home network.

## Preparation
1. Assign a static IP to the test machine.
2. Connect it to the Break zone switch.
3. Ensure `nmap` is installed on the test machine.

## Test Matrix
| # | Source | Target | Command | Expected Result |
|---|---|---|---|---|
| 1 | Break | Home | `ping <Home-IP>` | 100% packet loss |
| 2 | Break | Atlas | `nmap -Pn <Atlas-IP>` | Filtered |
| 3 | Break | Firewall Admin | `nmap -Pn <FW-IP>` | Filtered |
| 5 | Atlas | Break | `ping <Break-IP>` | 100% packet loss |

**Note on `nmap -Pn`:** Nmap may report "Host is up" even when the firewall is blocking traffic. This is because `-Pn` assumes the host is alive. Check the port state (filtered vs open) to verify the block.

## Verification
- If any test fails, check the physical cables.
- Ensure the firewall policy order is top-down (deny rules at the top).