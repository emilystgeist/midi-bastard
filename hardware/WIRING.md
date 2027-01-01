# MIDI Bastard — RP2350 Wiring & Pinout Guide

## 1. Power, Charging & Single-Port USB-C
- **18650 Cell:** `+` -> `TP4056 B+`, `-` -> `TP4056 B-`
- **Power Switch:** `TP4056 OUT+` -> Side SPST Rocker Switch -> `Pico 2 VSYS (Pin 39)`
- **Ground:** `TP4056 OUT-` -> `Pico 2 GND (Pin 38)`
- **6-Pin USB-C Breakout:**
  - `VBUS` -> `TP4056 IN+` AND via `1N5819` Schottky diode (cathode toward Pico) -> `Pico 2 VSYS (Pin 39)`
  - `GND` -> `TP4056 IN-`
  - `D+` -> Pico 2 underside test pad `TP3`
  - `D-` -> Pico 2 underside test pad `TP2`

## 2. RP2350 GPIO Pinout

| Function | GPIO | Physical Pin | Notes |
| :--- | :--- | :--- | :--- |
| TRS MIDI Out (`TX`) | GP0 | Pin 1 | 33 Ω resistor -> TRS Ring (TRS Tip -> 33 Ω -> 3V3) |
| TRS MIDI In (`RX`) | GP1 | Pin 2 | 6N138 optocoupler Pin 6 (with 10 kΩ pull-up to 3V3) |
| ST7789V `SCL` | GP2 | Pin 4 | SPI0 SCK |
| ST7789V `SDA` | GP3 | Pin 5 | SPI0 MOSI |
| ST7789V `RES` | GP4 | Pin 6 | Reset |
| ST7789V `DC` | GP5 | Pin 7 | Data/Command (`CS` -> GND, `BLK` -> 3V3) |
| Left Function Key | GP6 | Pin 9 | Active-low (`INPUT_PULLUP`) |
| Right Function Key | GP7 | Pin 10 | Active-low (`INPUT_PULLUP`) |
| Left Encoder `A` / `B` / `SW` | GP8 / GP9 / GP10 | Pins 11, 12, 14 | Common pins -> GND |
| Right Encoder `A` / `B` / `SW` | GP11 / GP12 / GP13 | Pins 15, 16, 17 | Common pins -> GND |
| Chromatic Keys `C`..`G#` | GP14..GP22 | Pins 19..22, 24..27, 29 | Direct-wired active-low (`C, C#, D, D#, E, F, F#, G, G#`) |
| Chromatic Keys `A`, `A#`, `B` | GP26, GP27, GP28 | Pins 31, 32, 34 | Direct-wired active-low |
