# Scripts

- `isolation-test.sh`: A bash script to run the nmap isolation matrix.
  - Requires a `targets.conf` file in the same directory (git-ignored) containing:
    ```bash
    HOME_IP="192.x.x.x"
    ATLAS_IP="192.x.x.x"
    FIREWALL_IP="192.x.x.x"
    ```