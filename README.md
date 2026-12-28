# MIDI BASTARD

A portable, battery-powered 12-key chromatic groovebox & MIDI controller built around the Raspberry Pi Pico 2 (RP2350) in a custom 3D-printed wedge enclosure.

## Hardware Spec
- **MCU:** Raspberry Pi Pico 2 / Pico 2 W (RP2350)
- **Display:** 2.0" 240×320 IPS TFT SPI (ST7789V)
- **Controls:**
  - 12-key chromatic octave (7 white + 5 black MX-style mechanical switches)
  - 2× side function keys (MX-style mechanical switches)
  - 2× EC11 rotary encoders with push-buttons
- **I/O:**
  - 2× 3.5mm TRS jacks (TRS MIDI / Audio)
  - Rear 6-pin USB-C breakout (charging + USB MIDI/flashing)
- **Power:** Single 18650 Li-ion cell + TP4056 charger + side SPST rocker switch

## 3D Printable Enclosure (`hardware/enclosure/`)
- `params.scad` — Parametric dimensions for tolerances, screen standoffs, and control layout
- `top.scad` — Support-free angled wedge top shell (prints upside down on the angled face)
- `bottom.scad` — Flat bottom plate with integrated 18650 cradle and Pico 2 mounting posts
