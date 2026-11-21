# Gateway Rollback Procedure

If the Lab Router fails and cannot be recovered quickly, follow these steps to restore household internet using the old ISP router.

## Steps
1. Power off the Lab Router and the Zone Firewall.
2. Disconnect the Lab Router from the modem (or the unmanaged switch).
3. Connect the old ISP router directly to the modem.
4. Power on the ISP router and wait for it to sync.
5. Restore household Wi-Fi (the old SSID and password will be active).

## Critical Safety Rule
**Never** connect the Zone Firewall directly to the modem. The Zone Firewall is unpatched and must never be exposed to the public internet. It must always sit behind a router.