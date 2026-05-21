# vpn-timezone-sync 🌍

> Sync your system timezone to your ProtonVPN exit node automatically.
> No mismatches. No leaks. No trace.

---

## What it does

When you connect to a VPN, your IP changes — but your system clock
still shows your real timezone. This script fixes that silently and
automatically.

- Detects your ProtonVPN exit node location
- Updates system timezone via `timedatectl` to match
- One command. Done.

---

## Dependencies

```bash
sudo apt install jq curl -y
```

| Tool | Purpose |
|---|---|
| `curl` | Fetches exit node info from ipapi.co |
| `jq` | Parses the JSON response |
| `timedatectl` | Updates system timezone |
| `nmcli` | Detects active VPN connection |

---

## Usage

1. Connect to ProtonVPN via the GUI
2. Run the script:

```bash
chmod +x vpn-timezone-sync.sh
sudo ./vpn-timezone-sync.sh
```

3. Restore your real timezone when done:

```bash
sudo timedatectl set-timezone Africa/Nairobi
```

---

## Pair With

- **Chameleon** Firefox extension → set timezone to `IP` mode
- **WebRTC disabled** in browser settings
- **Accept-Language** spoofed to match VPN country

---

## Requirements

- Linux (Kali / Ubuntu / Debian)
- ProtonVPN GUI v4.x
- Firefox + Chameleon extension

---

## Author

kim-aniDev
