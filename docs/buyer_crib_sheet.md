# Orchard Audio PecanPi Streamer Ultra
## Quick Start Guide

Thank you for your purchase. This unit ships with **xAMP Audio Streamer**, a
custom hi-fi streaming OS built specifically for the PecanPi DAC. Everything
below works out of the box.

---

## 1 · First Power-On

1. Connect your **speakers** to the rear analog outputs (XLR balanced or RCA
   single-ended). For headphones, use the dedicated headphone output.
2. Connect **ethernet** to the rear RJ-45 port. *Wired ethernet is strongly
   recommended for AirPlay 2 stability and bit-perfect FLAC streaming.*
3. Plug in the **power supply**. The 5" touchscreen will boot directly into
   the xAMP visualizer (~30 seconds).
4. The unit will display **its IP address on the idle screen** when not
   playing music. You'll need this to reach the web UI.

---

## 2 · Reach the Web UI from Your Phone or Laptop

Open any browser on a device on the **same network** and visit:

> **http://[your-streamer-ip]:8081**

Example: `http://192.168.1.135:8081`

You'll see the xAMP control surface — three tabs at the top:

- **Player** — now-playing card, VU meters, spectrum analyzer, transport, volume
- **Stations** — browse 50,000+ internet radio stations, search, favourites
- **About** — hardware specs, theme picker, alternative software guide

Add the page to your phone's home screen for an app-like icon.

---

## 3 · Play Music

**Three ways to start playback:**

### A. Internet Radio (50,000+ stations)
1. Tap the **Stations** tab
2. Browse Featured / By Genre / By Country / Hi-Res / Popular / Favourites,
   or use the search bar to find a specific station
3. Tap any station tile → playback starts immediately
4. Tap the **★** to favourite a station

### B. AirPlay 2 (from iPhone, iPad, Mac)
1. Open **Apple Music**, **Spotify**, or any audio app
2. Start playing a song
3. Tap the AirPlay icon → select **xAMP** from the device list
4. Volume slider on your phone now controls the streamer
5. (AirPlay 2 requires a flat home network — works best when phone and
    streamer are on the same Wi-Fi subnet.)

### C. Hi-Res FLAC Reference Tones (preloaded)
- Five 24-bit reference tracks live in the local library:
  - 24-bit / 96 kHz log sine sweep (20 Hz – 20 kHz)
  - 24-bit / 96 kHz pink noise
  - 24-bit / 96 kHz multitone (100 Hz + 1 kHz + 10 kHz)
  - 24-bit / 192 kHz pure 1 kHz reference
  - 24-bit / 96 kHz L/R channel test

---

## 4 · Themes (About tab)

Five colour palettes are pre-installed. Tap any swatch to apply instantly to
both the touchscreen and the web UI.

| Theme | Style |
|---|---|
| **Synthwave** (default) | Neon magenta + cyan, dark purple |
| **Vintage Hi-Fi** | Cream + brass, warm dark — classic Marantz vibe |
| **McIntosh Blue** | Cream face + electric blue, the Mac aesthetic |
| **Aurora** | Emerald + violet, northern lights |
| **Tron** | Pure black + electric blue + white, minimal |

---

## 5 · System Access (advanced)

The unit runs **Raspberry Pi OS Trixie** with these services:

- **MPD** (Music Player Daemon) on port 6600
- **xAMP web UI** on port 8081 (this control surface)
- **shairport-sync** with AirPlay 2 + nqptp companion
- **myMPD** on port 8080 (alternative web UI for power users)

**SSH credentials:**
- Host: `pi@[your-streamer-ip]`
- User: `pi`
- Password: `raspberry`
- *(Change the password with `passwd` after first login.)*

**Key files:**
- `/opt/streamer-webapp/` — xAMP web app source
- `/usr/local/bin/streamer-touchscreen` — touchscreen visualizer
- `/etc/streamer/brand.conf` — UI branding (editable JSON)
- `/etc/streamer/theme.conf` — active theme
- `/var/lib/streamer/favorites.json` — saved stations
- `/var/lib/mpd/music/HiRes-Demo/` — preloaded reference tracks

---

## 6 · Alternative Software (you're not locked in)

Want to use Volumio, Moode, Roon, LMS, or HQPlayer instead? Tap the **About**
tab in the web UI and read the **Alternative Software** card. Each option is
listed with price, install instructions, and a brief description. To switch:
flash a different OS image to the SD card with Raspberry Pi Imager.

> ⚠ Switching the SD card image **wipes xAMP and the favourites database**.
> Keep a backup of the SD card if you want to come back.

---

## 7 · Specifications (PecanPi Streamer Ultra Hardware)

| | |
|---|---|
| **DAC** | Dual Burr-Brown PCM1794A (monaural mode) |
| **Clock** | Crystek CCHD-575 ultra-low jitter (82 fSec) |
| **Volume** | SRC4193 |
| **Output stage** | OPA1612 dual differential, balanced |
| **SNR** | 130 dB (A-weighted) |
| **Dynamic range** | 125 dB |
| **THD+N** | -110 dB (0.0003 %) |
| **Outputs** | XLR balanced, RCA single-ended, headphone, S/PDIF |
| **Display** | 5" 800×480 TFT touchscreen |
| **Network** | Gigabit Ethernet + 802.11 Wi-Fi |
| **Resolutions supported** | 16/24-bit · 44.1 / 48 / 88.2 / 96 / 176.4 / 192 kHz |

---

## 8 · Troubleshooting

**No sound from speakers?**
- Check XLR/RCA cables are seated.
- Verify volume on the web UI is above 0%.
- Open the web UI → Player tab → confirm a track is playing.
- If using AirPlay, confirm phone and streamer are on the same Wi-Fi subnet.

**Touchscreen blank?**
- Wait 60 seconds after power-on. The pygame visualizer takes a moment to
  initialize on Pi 3B hardware.
- Check the HDMI/DSI ribbon cable is seated (rare).

**Can't reach the web UI?**
- Confirm the unit shows an IP address on the idle screen.
- Confirm your phone/laptop is on the same Wi-Fi network.
- Try `http://192.168.1.135:8081` from a different browser.

**Need to factory reset?**
- Stop xAMP services: `sudo systemctl stop streamer-webapp streamer-touchscreen`
- Re-flash the original SD card image (kept in your records).

---

## Support

This unit is sold as-is. The xAMP software is custom and not supported by
Orchard Audio (the original PecanPi Streamer Ultra has been discontinued).
For PecanPi DAC hardware questions: orchardaudio.com

For xAMP software issues: contact the seller via your eBay message thread.

---

*xAMP Audio Streamer · running on Orchard Audio PecanPi Streamer Ultra*
