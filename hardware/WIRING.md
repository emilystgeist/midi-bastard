# MIDI Bastard — RP2350 Wiring & Pinout Guide

## 1. Power, Charging & Single-Port USB-C (Diode-Free Topology)

```text
[6-Pin USB-C Breakout]
   ├── VBUS ───────────────────────────► TP4056 IN+
   ├── GND  ───────────────────────────► TP4056 IN-
   ├── D-   ───────────────────────────► Pico 2 TP2 (underside USB D-)
   └── D+   ───────────────────────────► Pico 2 TP3 (underside USB D+)

[18650 Li-Ion Cell]
   ├── (+)  ───────────────────────────► TP4056 B+
   └── (-)  ───────────────────────────► TP4056 B-

[TP4056 Output -> Pico 2]
   ├── OUT+ ──► [Side SPST Rocker] ────► Pico 2 VSYS (Pin 39)
   └── OUT- ───────────────────────────► Pico 2 GND  (Pin 38)
```

> **Note:** Because `Pico 2 VSYS` is fed exclusively through `TP4056 OUT+` and the side rocker switch, no Schottky diode is required. Simply ensure the **side rocker switch is ON** when connecting USB-C for firmware flashing or USB MIDI data (charging works with the switch either ON or OFF).

---

## 2. RP2350 (Pico 2 / Pico 2 W) GPIO Pinout

| Function | GPIO | Physical Pin | Connection Detail |
| :--- | :--- | :--- | :--- |
| **TRS MIDI Out (`TX`)** | GP0 | Pin 1 | Through **33 Ω resistor** -> TRS Ring (TRS Tip -> 33 Ω -> `3V3`, Sleeve -> `GND`) |
| **TRS MIDI In (`RX`)** | GP1 | Pin 2 | From **6N138 optocoupler** Pin 6 (with 10 kΩ pull-up to `3V3`) |
| **ST7789V `SCL`** | GP2 | Pin 4 | Hardware `SPI0 SCK` |
| **ST7789V `SDA`** | GP3 | Pin 5 | Hardware `SPI0 MOSI` |
| **ST7789V `RES`** | GP4 | Pin 6 | Display hardware reset |
| **ST7789V `DC`** | GP5 | Pin 7 | Data / Command (`CS` -> `GND`, `BLK` -> `3V3`) |
| **Left Function Key** | GP6 | Pin 9 | Active-low (`INPUT_PULLUP`, other leg -> `GND`) |
| **Right Function Key** | GP7 | Pin 10 | Active-low (`INPUT_PULLUP`, other leg -> `GND`) |
| **Left Encoder `A` / `B` / `SW`** | GP8 / GP9 / GP10 | Pins 11, 12, 14 | Common pins -> `GND` (`INPUT_PULLUP`) |
| **Right Encoder `A` / `B` / `SW`** | GP11 / GP12 / GP13 | Pins 15, 16, 17 | Common pins -> `GND` (`INPUT_PULLUP`) |
| **Chromatic Keys `C`..`G#`** | GP14..GP22 | Pins 19..22, 24..27, 29 | Direct-wired active-low (`C, C#, D, D#, E, F, F#, G, G#`) |
| **Chromatic Keys `A`, `A#`, `B`** | GP26, GP27, GP28 | Pins 31, 32, 34 | Direct-wired active-low |
