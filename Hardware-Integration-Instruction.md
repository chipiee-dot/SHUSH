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
3. In **Additional boards manager URLs**, paste:https://espressif.github.io/arduino-esp32/package_esp32_index.json
4. Click **OK**.
5. Open **Tools > Board > Boards Manager**, search `esp32`, install **esp32 by Espressif Systems**.
6. Install the USB serial driver for your board (CP210x or CH340) if needed.

---

## 3. What to Download Inside the IDE (Libraries)

Open **Tools > Manage Libraries** and install:

| Library | Author | Why |
| --- | --- | --- |
| **Adafruit SSD1306** | Adafruit | OLED display driver |
| **Adafruit GFX Library** | Adafruit | Graphics (installed automatically as a dependency) |

Already included with the ESP32 board package (no install needed):

- `WiFi.h`
- `WiFiClient.h`
- `Wire.h`
- `driver/i2s.h`

---

## 4. Wiring (Pins Used by the Sketch)

| Function | GPIO |
| --- | --- |
| Red LED | 18 |
| Green LED | 19 |
| Blue LED | 27 |
| Buzzer | 26 |
| Button (`INPUT_PULLUP`) | 32 |
| I2S SCK (BCLK) | 15 |
| I2S WS (LRCLK) | 5 |
| I2S SD (DIN) | 4 |
| OLED SDA | ESP32 default I2C SDA (21) |
| OLED SCL | ESP32 default I2C SCL (22) |

If your OLED uses different I2C pins, call `Wire.begin(sda, scl)` before `display.begin()` in `setup()`.

---

## 5. Wi-Fi & Server Settings (Edit These)

Open the sketch and edit the block at the top:

```cpp
const char* ssid = "HUAWEI-V5kY-TP";            // your 2.4 GHz Wi-Fi name
const char* password = "louisvuitton";          // your Wi-Fi password
const char* serverHost = "192.168.68.114";      // LAN IP of the SHUSH server PC
const int serverPort = 3001;                    // API port
const char* deviceApiKey = "MySecretDeviceKey123";
const char* deviceCode = "SHUSH-T03";          // Device Name

