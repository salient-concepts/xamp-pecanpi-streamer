# eBay Listing — Orchard Audio PecanPi Streamer Ultra
*(paste into the listing description editor — works in eBay's plain text or HTML mode)*

---

## TITLE (≤80 chars)

> **Orchard Audio PecanPi Streamer Ultra · Dual PCM1794A DAC · Custom Audiophile OS · DISCONTINUED**

(Alt title if 80 chars is tight: `Orchard Audio PecanPi Streamer Ultra Dual PCM1794A 130dB DISCONTINUED`)

---

## SUMMARY BULLETS (eBay's structured "item specifics" / top-of-listing bullets)

- **Discontinued audiophile streamer** — Orchard Audio's flagship, no longer in production
- **Dual Burr-Brown PCM1794A DAC** in monaural mode, 130 dB SNR, 125 dB DNR, -110 dB THD+N
- **Crystek CCHD-575** ultra-low-jitter clock (82 fSec)
- **5" 800×480 touchscreen** with live spectrum visualizer
- **Balanced XLR + RCA + headphone + S/PDIF** outputs
- **Custom xAMP Audio Streamer software** included — see below
- **Hi-res FLAC up to 24-bit / 192 kHz**
- **AirPlay 2 receiver** (iPhone, iPad, Mac native)
- **50,000+ internet radio stations** built-in
- **Wired Ethernet + Wi-Fi**
- **Sold as-is, fully tested, working perfectly**

---

## FULL DESCRIPTION

### What you're buying

The **Orchard Audio PecanPi Streamer Ultra** is a discontinued reference-grade
network audio streamer built around dual Burr-Brown PCM1794A DAC chips in
monaural mode. Orchard Audio shut down production of this model — you can
verify on their official site (search "PecanPi Streamer Ultra Rev 3.0") which
now shows it as **Out of Stock / Discontinued**.

This is the same DAC topology used in audiophile components 5–10× the price.
Dual PCM1794A in mono, balanced XLR outputs, OPA1612 op-amps, ultra-low
jitter Crystek master clock — these are reference-class measurements:

| Spec | Value | Context |
|---|---|---|
| **Signal-to-noise ratio** | 130 dB (A-weighted) | Reference-class |
| **Dynamic range** | 125 dB | Top tier |
| **THD+N** | -110 dB (0.0003%) | Inaudible |
| **Residual noise** | 1.6 µV (A-weighted) | Quieter than the air in your room |
| **Clock jitter** | 82 fSec (Crystek CCHD-575) | Lower than 99% of streamers |
| **Output stage** | OPA1612 dual differential balanced | Audiophile op-amp standard |

This unit has been **fully tested and is working perfectly**. It plays
flawlessly through both XLR balanced and RCA outputs, the touchscreen works,
the network connection is stable, and AirPlay 2 negotiates correctly on a
flat home network.

---

### What makes this listing different

Most discontinued PecanPi Streamers on the secondhand market ship with
default Volumio installed. **This unit comes with a completely custom
software stack — xAMP Audio Streamer — that I built specifically for this
sale and that you won't find anywhere else.**

#### xAMP Audio Streamer · what's preinstalled

A purpose-built hi-fi streaming OS with a branded touchscreen visualizer and
a polished phone-friendly web control surface:

**1 · Touchscreen visualizer (5" panel)**
- Real-time 64-band FFT spectrum analyzer rendered directly via SDL2 (no
  browser, no chromium overhead, no laggy webview)
- Reactive bass glow + mirror reflection
- Now-playing strip with track title, artist, format badge (24-bit / 96 kHz)
- **Idle screen** with huge clock + brand + network IP — looks great when
  not playing
- Five colour themes: Synthwave, Vintage Hi-Fi, McIntosh Blue, Aurora, Tron

**2 · Phone-friendly web control app (port 8081)**
- Open the streamer's IP from any phone browser → full app-style UI
- Three tabs: **Player** · **Stations** · **About**
- Twin McIntosh-blue VU meters (cream face, blue needles, peak-hold)
- 32-band gold spectrum analyzer with peak caps
- Transport controls + volume slider
- Add to home screen for an app icon

**3 · 50,000+ internet radio stations**
- Built-in browser via radio-browser.info — Featured / By Genre / By Country
  / Hi-Res only / Most Popular / Search
- **Curated audiophile featured list** — Radio Paradise FLAC × 4, Linn Jazz,
  Linn Classical, Linn Radio, Naim Radio FLAC, Naim Jazz FLAC, BBC Radio 3,
  BBC 6 Music, France Musique, FIP, SomaFM × 5, Jazz24, WBGO, ABC Jazz, ABC
  Classic, KEXP, WFMU, Klassik Radio Pure, Venice Classic Radio Italia
- **Favourites star button** — saved across reboots
- One-tap to start playback

**4 · AirPlay 2 receiver**
- Built from source with mikebrady's shairport-sync 5.0.2 + nqptp companion
  daemon for proper PTP timing
- Shows up as a first-class AirPlay device on iPhone / iPad / Mac (not
  buried under "Other Speakers" like AirPlay 1)
- Auto-pauses MPD when an AirPlay session starts so the DAC is freed cleanly

**5 · Hi-res FLAC reference library (preloaded)**
- Five 24-bit pristine test tones generated with sox:
  - 24-bit / 96 kHz log sine sweep (20 Hz – 20 kHz, 60s)
  - 24-bit / 96 kHz pink noise (30s, noise floor test)
  - 24-bit / 96 kHz multitone (100 Hz + 1 kHz + 10 kHz, IMD test)
  - 24-bit / **192 kHz** pure 1 kHz reference
  - 24-bit / 96 kHz L/R channel test
- Demonstrates the DAC's full bit-depth and sample-rate capability

**6 · Five colour themes**
- **Synthwave** (default) — neon magenta + cyan, deep purple — modern,
  photogenic
- **Vintage Hi-Fi** — cream + brass + warm dark — classic Marantz vibe
- **McIntosh Blue** — cream face + electric blue — the McIntosh aesthetic
- **Aurora** — emerald + violet — northern lights
- **Tron** — pure black + electric blue + white — minimal
- Tap any swatch in the About tab → both touchscreen and web UI switch
  instantly

#### Architecture (for the tech-curious)

```
MPD (audio engine) ─┬─> ALSA hw:ApplePiDAC,0 ──> dual PCM1794A ──> XLR/RCA
                    │
                    └─> /tmp/mpd.fifo ──> spectrum/visualizer (touchscreen + web)

shairport-sync v5.0.2 ──> ALSA (exclusive) ──> dual PCM1794A    [AirPlay 2]
nqptp ──> PTP timing for AirPlay 2

xAMP webapp (aiohttp + WebSocket) ──> phone/laptop browser at port 8081
xAMP touchscreen (pygame + KMSDRM)  ──> /dev/dri/card0 at 30 FPS
```

All open source. All documented. All replaceable.

#### Not locked in — switch to anything

The About tab in the web app includes a full **Alternative Software**
section listing every popular Pi-based audiophile OS with install
instructions:

- **Volumio** — most popular Pi audiophile OS (free + €30 Premium)
- **Moode Audio** — pure free, audiophile-focused, deep DSP
- **piCorePlayer + Lyrion (LMS)** — Squeezebox ecosystem
- **RoPieee + Roon** — best-in-class library mgmt ($130/yr Roon subscription)
- **HQPlayer NAA** — audiophile upsampling holy grail (€230 HQP server)
- **DietPi + MPD** — minimal roll-your-own

To switch: pull the SD card, flash a different image with Raspberry Pi
Imager, plug back in. Most options auto-detect the PecanPi DAC.

---

### Hardware Inventory (what's in the box)

- 1 × Orchard Audio PecanPi Streamer Ultra (Rev 3.0)
- 1 × Original power supply
- 1 × SD card preloaded with xAMP Audio Streamer
- 1 × Printed quick-start guide
- *(Original packaging from Orchard Audio is the simple brown shipping
  box — no manual or remote was ever included by the manufacturer.)*

---

### Why this is a great buy

1. **Genuinely discontinued** — Orchard Audio no longer makes this. Verified
   on their site. The DAC topology (dual PCM1794A in mono with proper
   reclocking) is increasingly rare in modern streamers, which mostly use
   ESS SABRE chips. PCM1794A is the *audiophile-preferred* sound — warm,
   dimensional, distortion well below audibility.
2. **Reference measurements** at a fraction of the price of similarly-spec'd
   streamers (Holo Audio, MSB, dCS — all $5K+). Same specs, $499.
3. **Custom software you won't find anywhere else** — the xAMP stack adds
   genuine value over a stock Volumio install: branded visualizer, polished
   phone UI, 50,000-station browser, AirPlay 2 from source, hi-res reference
   library, theme system.
4. **You're not locked in** — the unit is just a Raspberry Pi 3B + the
   PecanPi DAC HAT. Any Pi audiophile OS will run on it. You can keep xAMP
   forever, switch to Volumio next week, switch to Roon next month. Your
   choice.
5. **Hardware is bulletproof** — no moving parts, no fans, no failure modes.
   The Pi 3B and PecanPi DAC have a track record of running for years
   without issue.

---

### Shipping & Returns

- Ships within 2 business days of cleared payment
- Insured shipping included
- Returns accepted within 14 days for any reason

---

### Questions?

Send me an eBay message — happy to answer technical questions about the DAC,
the software stack, or how to flash a different OS image.

---

*Discontinued audiophile gear is increasingly rare. This unit will not be
relisted.*
