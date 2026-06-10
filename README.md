# xAMP Audio Streamer — PecanPi build

The complete software stack for **one specific unit**: an **Orchard Audio
PecanPi Streamer Ultra Rev 3.0** running Salient Concepts' custom **xAMP**
streaming OS.

This is a **one-off build**. The PecanPi Streamer Ultra is discontinued
hardware (Orchard Audio shut down production); a single refurbished unit was
acquired, reflashed with xAMP, and sold in May 2026. This repository is a
**frozen artifact** of exactly what shipped, preserved so the buyer can
restore, rebuild, fork, or audit any part of the unit.

The xAMP software family also targets two ongoing product lines:

- **xAMP Mini** — Pi 3A+ with Bluetooth audio, Salient-built chassis *(separate
  repo, source TBA)*
- **xAMP Beocreate** — HiFiBerry Beocreate amp HAT, Salient-built chassis
  *(separate repo, source TBA)*

---

## Restorable SD card image

The as-shipped image is published on the
[Releases page](https://github.com/salient-concepts/xamp-pecanpi-streamer/releases/latest).
See the release notes for flash instructions and SHA-256 verification.

---

## Hardware this build targets

| Component | Detail |
|---|---|
| **Platform** | Raspberry Pi 3B (1 GB RAM, aarch64, Pi OS Trixie) |
| **DAC** | Dual Burr-Brown **PCM1794A** in monaural mode |
| **Volume** | TI **SRC4193** |
| **Clock** | Crystek **CCHD-575** ultra-low jitter (82 fSec) |
| **Output stage** | TI **OPA1612** dual differential balanced |
| **SNR** | 130 dB (A-weighted) |
| **Dynamic range** | 125 dB |
| **THD+N** | -110 dB (0.0003 %) |
| **Residual noise** | 1.6 µV (A-weighted) |
| **Analog outputs** | Balanced **XLR** · single-ended **RCA** |
| **Display** | 5″ 800×480 DSI TFT touchscreen |
| **Network** | 100 Mbit Ethernet + 802.11n **2.4 GHz** Wi-Fi (Pi 3B is 2.4 GHz only) |
| **Storage** | 64 GB microSD |
| **Sample rates** | 44.1 / 48 / 88.2 / 96 / 176.4 / 192 kHz |
| **Bit depths** | 16 / 24 |

Orchard Audio's product page for this Rev 3.0 unit:
<https://orchardaudio.com/products/pecanpi-streamer> *(now listed as
Out of Stock / Discontinued)*.

---

## Software stack

| Layer | Component | Notes |
|---|---|---|
| Audio engine | **MPD** | Exclusive ALSA out to `hw:ApplePiDAC,0`; FIFO out to `/tmp/mpd.fifo` for the visualizer |
| AirPlay 2 receiver | **shairport-sync 5.0.2** + **nqptp** | Built from source (see [`build/build_airplay2.sh`](build/build_airplay2.sh)); proper PTP timing via nqptp; auto-pause MPD hook |
| Web control surface | **streamer-webapp** | aiohttp + WebSocket on `:8081`; three tabs (Player · Stations · About); 50,000+ stations via radio-browser.info; saved favorites |
| Touchscreen UI | **streamer-touchscreen** | pygame 2.6 + SDL2 + KMSDRM at `/dev/dri/card0`; 64-band FFT spectrum + twin VU meters + idle screen with clock + dual-IP display; Comitup setup-mode screen |
| Wi-Fi onboarding | **Comitup** | First-power-on captive portal (no headless config); hotspot named `PecanPi-Streamer-Setup-<nnn>` |
| Power-user UI | **myMPD** | `:8080`, optional, alternative to streamer-webapp |
| Themes | 5 built-in | Synthwave (default) · Vintage Hi-Fi · McIntosh Blue · Aurora · Tron; tap a swatch in About → applied to both touchscreen and web UI |

---

## Repo layout

The directory tree mirrors the Pi's filesystem — every file is at the path
where it lives on a running unit. Drop the contents onto a freshly-flashed
Raspberry Pi OS Trixie SD card, install the apt deps (see
[`build/build_airplay2.sh`](build/build_airplay2.sh) and the per-service
notes), and the unit comes up.

```
boot/firmware/config.txt           # dtoverlay=applepi-dac, vc4-kms-v3d, etc.
etc/streamer/                      # brand.conf (xAMP branding), theme.conf (active theme)
etc/systemd/system/                # streamer-webapp, streamer-touchscreen, shairport drop-in
etc/mpd.conf
etc/shairport-sync.conf
opt/streamer-webapp/               # server.py + static/index.html (the web UI)
usr/local/bin/
  streamer-touchscreen             # pygame visualizer
  pecanpi_visualizer               # v1 direct-framebuffer visualizer (legacy)
usr/local/lib/systemd/system/nqptp.service
var/lib/streamer/favorites.json    # buyer's saved stations (ships empty)
var/lib/mpd/music/HiRes-Demo/      # 5 preloaded 24-bit reference FLACs
build/build_airplay2.sh            # shairport-sync 5.0.2 + nqptp build recipe
build/ship_prep.sh                 # final-step pre-ship reset to Comitup hotspot mode
docs/getting_started.{md,pdf,css}  # 1-page printed quick-start that ships with the unit
docs/buyer_crib_sheet.md           # extended reference
docs/ebay_listing_copy.md          # the sale listing text (historical)
snapshots/                         # dd image of fully-baked SD card (gitignored, local-only)
```

---

## Restoring the SD card

The unit shipped with a single 64 GB microSD card preflashed. A `dd` snapshot
of the fully-baked card is kept locally by the seller (gitignored, not in this
repo). To restore:

```bash
gunzip -c xamp-buyer-restore-YYYYMMDD-HHMMSS.img.gz | \
  sudo dd of=/dev/sdX bs=4M conv=fsync status=progress
```

Replace `/dev/sdX` with your SD card device. Use **Raspberry Pi Imager** if
you'd rather a GUI — it accepts `.img.gz` directly.

If you don't have the snapshot image, rebuild from this repo on a fresh
Raspberry Pi OS Trixie image:

1. Flash Pi OS Trixie 64-bit to a 32 GB+ SD card with Raspberry Pi Imager
2. First-boot, set hostname / user (`pi`) / password (`raspberry`) / enable SSH
3. Install deps: `sudo apt install mpd mympd python3-pygame python3-aiohttp python3-mpd python3-numpy comitup` (see [`build/`](build/) for the AirPlay 2 source build)
4. Copy the contents of this repo onto the corresponding paths on the SD card
5. `sudo systemctl daemon-reload && sudo systemctl enable streamer-webapp streamer-touchscreen mpd shairport-sync comitup`
6. Reboot

---

## License

Wrapper code is **MIT-licensed** — see [`LICENSE`](LICENSE). The build script
fetches third-party software (notably **shairport-sync** GPL-2.0+ and **nqptp**
GPL-3.0+) which carry their own licenses; those licenses apply to the binaries
on a flashed unit, not to the source files in this repo.

---

## About

xAMP Audio Streamer is built by [**Salient Concepts**](https://github.com/salient-concepts). This particular unit was sold on eBay May 2026 — *as-is, no warranty implied or expressed*.

Buyer questions: via your eBay message thread.
