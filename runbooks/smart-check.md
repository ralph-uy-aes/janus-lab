# Runbook: Checking Drive Health

Before putting a drive into service, it must pass a health check. We use `smartmontools`.

## Commands
```bash
# Install the tool (on Ubuntu Live USB)
sudo apt update && sudo apt install smartmontools

# View all attributes
sudo smartctl -a /dev/sdX

# Run a short test
sudo smartctl -t short /dev/sdX

# Run a long test (takes 1-3 hours)
sudo smartctl -t long /dev/sdX

# View SMART data for a drive behind a USB bridge
sudo smartctl -d sat -a /dev/sdX
```

## How to read the output
Look at the `RAW_VALUE` column in the attributes table:
*   **ID 9 (Power_On_Hours):** How long the drive has been running. Under 5,000 is low. Over 50,000 is very old.
*   **ID 5 (Reallocated_Sector_Ct):** Bad sectors swapped for spares. 0 is ideal. 1-5 is okay. Growing numbers mean the drive is dying.
*   **ID 197 (Current_Pending_Sector):** Sectors waiting to be remapped. Anything above 0 is a warning.

## Reject Rule
Reject the drive if:
*   The long test fails.
*   Reallocated or Pending sectors grow between two tests.
*   The `SMART overall-health self-assessment test result` says FAILED.