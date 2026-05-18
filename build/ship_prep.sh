#!/usr/bin/env bash
# PecanPi Streamer — final shipping prep
# Run this as the LAST step before powering off and shipping the unit.
#
# What it does:
#   1. Installs Comitup for first-boot WiFi onboarding
#   2. Brands the hotspot SSID + captive portal
#   3. Wipes the seller's WiFi credentials so the buyer's network is the first
#   4. Reboots → Pi comes up broadcasting the setup hotspot
#
# WARNING: After this runs and reboots, you will LOSE SSH access until the
# buyer plugs in power on their network and configures WiFi via the captive
# portal. Do NOT run this until you are physically done with the unit.

set -euo pipefail

if [ "${CONFIRM:-}" != "yes" ]; then
    echo "This script reboots the Pi into setup-hotspot mode and you lose SSH."
    echo "Re-run with: CONFIRM=yes bash $0"
    exit 1
fi

log() { echo "[$(date +%H:%M:%S)] $*" >&2; }

# ── 1. Install Comitup ────────────────────────────────────────────────────────
log "Refreshing apt cache (stale metadata 404s on Comitup repo's deleted point releases)"
sudo DEBIAN_FRONTEND=noninteractive apt-get update -qq

log "Installing Comitup (will pull NetworkManager as a dependency)"
sudo DEBIAN_FRONTEND=noninteractive apt install -y comitup

# ── 2. Brand the hotspot + captive portal ────────────────────────────────────
log "Branding hotspot as 'PecanPi-Streamer-Setup'"
sudo tee /etc/comitup.conf > /dev/null <<'EOF'
# PecanPi Streamer Comitup configuration
ap_name: PecanPi-Streamer-Setup-<nnn>
ap_password:
web_service: comitup-web.service
service_name: pecanpi-streamer
verbose: 1
EOF

# ── 3. Wipe seller WiFi credentials ──────────────────────────────────────────
log "Wiping wpa_supplicant credentials so buyer's network is the only one configured"
sudo rm -f /etc/wpa_supplicant/wpa_supplicant-wlan0.conf
sudo rm -f /etc/wpa_supplicant/wpa_supplicant.conf
# NetworkManager connections (created if NM was already configured)
sudo find /etc/NetworkManager/system-connections/ -type f -delete 2>/dev/null || true

# ── 4. Confirm services + reboot ─────────────────────────────────────────────
log "Enabling comitup at boot"
sudo systemctl enable comitup

log "All done. Rebooting in 5 seconds. After reboot:"
log "  - Pi will broadcast WiFi 'PecanPi-Streamer-Setup-NNN' (no password)"
log "  - Buyer connects phone to that network"
log "  - Captive portal opens automatically"
log "  - Buyer picks their home WiFi → enters password → done"
log "  - Pi joins their WiFi as a normal client"
sleep 5
sudo systemctl reboot
