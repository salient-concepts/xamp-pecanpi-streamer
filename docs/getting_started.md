# xAMP Audio Streamer

## Quick Start Guide

*running on Orchard Audio PecanPi Streamer Ultra*

---

> **Note:** xAMP is custom software built specifically for this unit. Keep it as long as you like, or switch to one of the alternatives (Volumio, Moode, Roon, LMS, HQPlayer) in the **ABOUT** tab. Your choice.

### 1 — Connect

- **Speakers or amplifier** to the rear analog outputs — **XLR balanced** or **RCA single-ended**
- **Ethernet** to the rear RJ-45 port — *recommended* for AirPlay 2 stability and bit-perfect FLAC, or use Wi-Fi (next step)
- **Power adapter** — the 5″ touchscreen boots in about 60–90 seconds

### 2 — Wi-Fi setup (skip if you're using ethernet)

The touchscreen will show **WIFI SETUP NEEDED** with a hotspot name.

1. On your phone, enable **airplane mode**, then turn **Wi-Fi back on** (this prevents phone OS quirks during setup)
2. Join the network shown on the touchscreen: `PecanPi-Streamer-Setup-XXX` (no password)
3. The captive portal opens automatically — if not, open `http://10.41.0.1` in any browser
4. **Pick your 2.4 GHz home Wi-Fi** *(this streamer is 2.4 GHz only — if your router broadcasts one SSID for both bands, that works too)*
5. Enter your Wi-Fi password and submit. Your phone reconnects to your home Wi-Fi automatically.

### 3 — Reach the web UI

Look at the touchscreen — it now shows your streamer's **IP address**.

Open **`http://[that-ip]:8081`** in any browser on the same network (phone, laptop, tablet).

### 4 — Using the web UI

Three tabs at the top:

| | |
|---|---|
| **PLAYER** | Now-playing card, twin McIntosh-blue VU meters, 32-band spectrum, transport controls, volume |
| **STATIONS** | 50,000+ internet radio — sub-tabs for Featured (curated audiophile), Genre, Country, Hi-Res, Popular, Favorites. Tap a station to play. Tap **★** to save a favorite. |
| **ABOUT** | Theme picker (5 looks: Synthwave, Vintage Hi-Fi, McIntosh Blue, Aurora, Tron), hardware specs, alternative software guide |

**AirPlay 2** — your iPhone, iPad, or Mac sees the unit as **xAMP** in any AirPlay picker.
**Hi-res demo tones** are preloaded in the local library (24-bit / 96 kHz and 192 kHz reference tracks).
**Power-user UI** at `http://[ip]:8080` (myMPD, optional).

### 5 — Advanced

- **SSH:** `pi@[ip]` &nbsp; password `raspberry` *(change with `passwd` after first login)*
- **Factory reset:** re-flash the original SD card image (kept by seller — message via eBay)
- **Switch OS:** see the *Alternative Software* card in the ABOUT tab

---

**xAMP Audio Streamer** · Salient Concepts · sold as-is · questions via eBay message
