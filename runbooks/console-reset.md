# Runbook: Console Resets

When taking an enterprise firewall out of an unknown state, use the console port to factory reset it.

## Generic Connection
*   **Cable:** USB-to-RJ45 (FTDI chipset recommended).
*   **Terminal Software:** PuTTY, screen, or minicom.
*   **Baud Rate:** 9600, 8-N-1 (No parity, 1 stop bit, no flow control).

## FortiGate Reset
1. Connect console cable and open terminal.
2. Boot the device.
3. Login with username `admin` and a blank password.
4. At the prompt, type `execute factoryreset`.
5. Confirm with `y`. The device will reboot.

## WatchGuard Reset
1. Power off the device.
2. Press and hold the recessed **Reset** button on the front panel.
3. While holding Reset, plug the power back in.
4. Wait for the "Attn" LED to flash red, then release.
5. Perform a hard power cycle (hold power for 5 seconds, then turn back on).

*Note: Credentials for new admin accounts must go directly into the password manager.*