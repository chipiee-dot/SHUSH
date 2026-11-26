==== START COPY HERE ====
# SHUSH-T03 — Arduino IDE Setup & Wi-Fi Connection Guide

This file explains how to set up the Arduino IDE, which libraries to install, how to wire the ESP32, how to set the Wi-Fi name/password and server address, how to upload, and includes the full Arduino sketch.

---

## 1. What You Need

- ESP32 development board
- USB **data** cable (not charge-only)
- I2S microphone (INMP441 or similar)
- SSD1306 128x64 OLED (I2C, address `0x3C`)
- RGB LED (or 3 LEDs) + resistors
- Buzzer
- Push button
- Computer with **Arduino IDE 2.x**

---

## 2. Install the ESP32 Board Package

1. Open the Arduino IDE.
2. **File > Preferences** (Windows/Linux) or **Arduino > Preferences** (macOS).
3. In **Additional boards manager URLs**, paste: