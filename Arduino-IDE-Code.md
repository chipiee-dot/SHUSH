#include <WiFi.h>
#include <WiFiClient.h>
#include <Wire.h>
#include <Adafruit_GFX.h>
#include <Adafruit_SSD1306.h>
#include <driver/i2s.h>

// WIFI & SERVER SETTINGS
const char* ssid = "HUAWEI-V5kY-TP"; 
const char* password = "louisvuitton";  
const char* serverHost = "192.168.68.114"; 
const int serverPort = 3001;
const char* deviceApiKey = "MySecretDeviceKey123";
const char* deviceCode = "SHUSH-T03";

// HARDWARE PINS
#define R_PIN       18
#define G_PIN       19
#define B_PIN       27
#define BUZZER_PIN  26
#define BUTTON_PIN  32

#define I2S_SCK  15
#define I2S_WS    5
#define I2S_SD    4

// TIMING SETTINGS
const unsigned long CONFIRM_MS = 3000;
const unsigned long GRACE_MS = 2000;
const unsigned long ALARM_MS = 2000;
const unsigned long HIGH_BLINK_MS = 120;
const unsigned long WARNING_HOLD_MS = 1000;
const unsigned long RECONNECT_INTERVAL = 5000;
const unsigned long SEND_INTERVAL = 2000;
const unsigned long DEBOUNCE_MS = 50;
const unsigned long MAINTENANCE_CHECK_MS = 5000; 

// THRESHOLDS (Now dynamically updated by the server)
int HIGH_THRESHOLD = 70; // Default
int LOW_THRESHOLD = 50;  // Default

const int32_t PEAK_FOR_LEVEL_100 = 2000000;
const int BUZZER_DUTY = 30;

Adafruit_SSD1306 display(128, 64, &Wire, -1);

bool deviceEnabled = true;
bool lastButtonReading = HIGH;
bool buttonState = HIGH;
unsigned long lastDebounceTime = 0;

bool isMaintenanceMode = false;
unsigned long lastMaintenanceCheck = 0;

unsigned long accumulatedHighMs = 0;
bool highPhaseActive = false;
unsigned long highPhaseStart = 0;
bool dipActive = false;
unsigned long dipStart = 0;

bool alarmActive = false;
unsigned long alarmStart = 0;
unsigned long soundCount = 0;

int32_t i2sBuffer[512];
int currentLevel = 0;
int32_t currentPeak = 0;

unsigned long lastBlinkChange = 0;
bool ledState = false;
bool buzzerOn = false;

unsigned long lastSendTime = 0;
unsigned long lastWarningTime = 0;
unsigned long lastReconnectAttempt = 0;

bool systemOnline = false;
bool lastSentOnlineState = false;

enum State { QUIET, WARNING, CONFIRMING, ALARM };
State currentState = QUIET;
State lastState = QUIET;

void setLED(bool r, bool g, bool b) {
  digitalWrite(R_PIN, r ? HIGH : LOW);
  digitalWrite(G_PIN, g ? HIGH : LOW);
  digitalWrite(B_PIN, b ? HIGH : LOW);
}

void buzzerQuietOn() { ledcWrite(BUZZER_PIN, BUZZER_DUTY); }
void buzzerOff() { ledcWrite(BUZZER_PIN, 0); }

void i2s_init() {
  i2s_config_t cfg = {
    .mode = (i2s_mode_t)(I2S_MODE_MASTER | I2S_MODE_RX),
    .sample_rate = 16000,
    .bits_per_sample = I2S_BITS_PER_SAMPLE_32BIT,
    .channel_format = I2S_CHANNEL_FMT_ONLY_LEFT,
    .communication_format = I2S_COMM_FORMAT_STAND_I2S,
    .intr_alloc_flags = ESP_INTR_FLAG_LEVEL1,
    .dma_buf_count = 4,
    .dma_buf_len = 256,
    .use_apll = false,
    .tx_desc_auto_clear = false,
    .fixed_mclk = 0
  };
  i2s_driver_install(I2S_NUM_0, &cfg, 0, NULL);
  i2s_pin_config_t pins = {
    .bck_io_num = I2S_SCK,
    .ws_io_num = I2S_WS,
    .data_out_num = I2S_PIN_NO_CHANGE,
    .data_in_num = I2S_SD
  };
  i2s_set_pin(I2S_NUM_0, &pins);
}

int peakToLevel(int32_t peak) {
  if (peak <= 0) return 0;
  float lvl = (float)peak / (float)PEAK_FOR_LEVEL_100 * 100.0f;
  if (lvl > 100) lvl = 100;
  return (int)lvl;
}

void readSound(int32_t &outPeak, int &outLevel) {
  size_t bytesRead = 0;
  i2s_read(I2S_NUM_0, i2sBuffer, sizeof(i2sBuffer), &bytesRead, 0);
  int samples = bytesRead / sizeof(int32_t);
  int32_t peak = 0;
  for (int i = 0; i < samples; i++) {
    int32_t s = i2sBuffer[i] >> 8;
    int32_t a = abs(s);
    if (a > peak) peak = a;
  }
  outPeak = peak;
  outLevel = peakToLevel(peak);
}

void communicateWithServer(int level, const char* status, bool readReply = false) {
  if (WiFi.status() != WL_CONNECTED) {
    systemOnline = false;
    if (millis() - lastReconnectAttempt > RECONNECT_INTERVAL) {
      lastReconnectAttempt = millis();
      WiFi.disconnect();
      WiFi.begin(ssid, password);
    }
    return;
  }

  WiFiClient client;
  if (!client.connect(serverHost, serverPort, 500)) {
    systemOnline = false;
    return;
  }

  String payload = "{\"deviceCode\":\"" + String(deviceCode) + "\",\"level\":" + String(level) + ",\"status\":\"" + status + "\"}";
  String request = "POST /api/device/readings HTTP/1.1\r\n";
  request += "Host: " + String(serverHost) + ":" + String(serverPort) + "\r\n";
  request += "Content-Type: application/json\r\n";
  request += "x-device-key: " + String(deviceApiKey) + "\r\n";
  request += "Content-Length: " + String(payload.length()) + "\r\n";
  request += "Connection: close\r\n\r\n";
  request += payload;

  client.print(request);

  if (readReply) {
    client.setTimeout(1000);
    String response = client.readString();
    
    if (response.indexOf("\"maintenance\":true") > 0) {
      isMaintenanceMode = true;
    } else {
      isMaintenanceMode = false;
    }

    // Read the new threshold and calculate Low Warning
    int tIndex = response.indexOf("\"threshold\":");
    if (tIndex > 0) {
      int tStart = tIndex + 12;
      int tEnd = response.indexOf(",", tStart);
      if (tEnd == -1) tEnd = response.indexOf("}", tStart);
      if (tEnd > tStart) {
        String tStr = response.substring(tStart, tEnd);
        HIGH_THRESHOLD = tStr.toInt();
        
        // Warning is dynamically 30% lower than the High threshold
        LOW_THRESHOLD = HIGH_THRESHOLD - (HIGH_THRESHOLD * 0.3);
        if (LOW_THRESHOLD < 10) LOW_THRESHOLD = 10; 
      }
    }
    systemOnline = true;
  }
  
  client.flush();
  client.stop();
  if (!readReply) systemOnline = true;
}

void resetMonitoring() {
  accumulatedHighMs = 0;
  highPhaseActive = false;
  dipActive = false;
  alarmActive = false;
  alarmStart = 0;
  currentState = QUIET;
  lastState = QUIET;
  ledState = false;
  buzzerOn = false;
  currentLevel = 0;
  currentPeak = 0;
  buzzerOff();
  setLED(false, false, false);
}

void checkButton() {
  bool reading = digitalRead(BUTTON_PIN);
  unsigned long now = millis();

  if (reading != lastButtonReading) {
    lastDebounceTime = now;
  }

  if ((now - lastDebounceTime) > DEBOUNCE_MS) {
    if (reading != buttonState) {
      buttonState = reading;
      if (buttonState == LOW) {
        deviceEnabled = !deviceEnabled;
        if (!deviceEnabled) {
          resetMonitoring();
          WiFi.disconnect();
          systemOnline = false;
        } else {
          resetMonitoring();
          WiFi.begin(ssid, password);
          lastReconnectAttempt = now;
        }
      }
    }
  }
  lastButtonReading = reading;
}

void setup() {
  Serial.begin(115200);
  delay(300);

  pinMode(R_PIN, OUTPUT);
  pinMode(G_PIN, OUTPUT);
  pinMode(B_PIN, OUTPUT);
  pinMode(BUZZER_PIN, OUTPUT);
  pinMode(BUTTON_PIN, INPUT_PULLUP);

  ledcAttach(BUZZER_PIN, 1000, 8);
  buzzerOff();
  setLED(false, false, false);

  i2s_init();

  if (!display.begin(SSD1306_SWITCHCAPVCC, 0x3C)) {
    while (1);
  }
  display.setTextColor(SSD1306_WHITE);
  WiFi.begin(ssid, password);
}

void loop() {
  unsigned long now = millis();

  checkButton();

  if (!deviceEnabled) {
    setLED(false, false, false);
    buzzerOff();
    display.clearDisplay();
    display.setTextSize(2);
    display.setCursor(20, 15);
    display.print("DEVICE");
    display.setCursor(35, 38);
    display.print("OFF");
    display.display();
    return;
  }

  if (now - lastMaintenanceCheck > MAINTENANCE_CHECK_MS) {
    lastMaintenanceCheck = now;
    communicateWithServer(currentLevel, "PING", true); 
  }

  if (isMaintenanceMode) {
    setLED(false, false, false);
    buzzerOff();
    display.clearDisplay();
    display.setTextSize(1);
    display.setCursor(10, 20);
    display.print("MAINTENANCE MODE");
    display.setCursor(10, 40);
    display.print("SHUSH");
    display.display();

    if (now - lastSendTime > SEND_INTERVAL) {
      lastSendTime = now;
      communicateWithServer(0, "MAINTENANCE", false);
    }
    return;
  }

  int32_t peak = 0;
  int level = 0;
  readSound(peak, level);
  currentPeak = peak;
  currentLevel = level;

  if (!alarmActive) {
    bool isHigh = (level >= HIGH_THRESHOLD);
    
    if (isHigh) {
      if (dipActive) {
        if ((now - dipStart) >= GRACE_MS) {
          accumulatedHighMs = 0;
          highPhaseActive = false;
        }
        dipActive = false;
      }
      if (!highPhaseActive) {
        highPhaseActive = true;
        highPhaseStart = now;
      }
      accumulatedHighMs += (now - highPhaseStart);
      highPhaseStart = now;

      if (accumulatedHighMs >= CONFIRM_MS) {
        alarmActive = true;
        alarmStart = now;
        accumulatedHighMs = 0;
        highPhaseActive = false;
        dipActive = false;
        soundCount++;
        
        communicateWithServer(currentLevel, "ALERT", false);
        lastSendTime = now; 
        
      } else {
        currentState = CONFIRMING;
      }
    } else {
      if (highPhaseActive) {
        accumulatedHighMs += (now - highPhaseStart);
        highPhaseActive = false;
      }
      if (!dipActive) {
        dipActive = true;
        dipStart = now;
      }
      if (now - dipStart >= GRACE_MS) {
        accumulatedHighMs = 0;
        dipActive = false;
      }
      
      if (level >= LOW_THRESHOLD) {
        currentState = WARNING;
        lastWarningTime = now; 
      } else {
        if (currentState == WARNING && (now - lastWarningTime > WARNING_HOLD_MS)) {
           currentState = QUIET; 
        } else if (currentState != WARNING) {
           currentState = QUIET;
        }
      }
    }
  }

  if (alarmActive) {
    currentState = ALARM;
    if (now - alarmStart >= ALARM_MS) {
      alarmActive = false;
      buzzerOff();
      buzzerOn = false;
    }
  }

  if (currentState != lastState) {
    lastBlinkChange = now;
    ledState = false;
    if (lastState == ALARM) {
      buzzerOff();
      buzzerOn = false;
    }
    lastState = currentState;
  }

  switch (currentState) {
    case QUIET:
      setLED(false, false, false);
      if (buzzerOn) { buzzerOff(); buzzerOn = false; }
      break;
    case WARNING:
    case CONFIRMING:
      setLED(false, true, false); 
      if (buzzerOn) { buzzerOff(); buzzerOn = false; }
      break;
    case ALARM:
      if (now - lastBlinkChange >= HIGH_BLINK_MS) {
        lastBlinkChange = now;
        ledState = !ledState;
        buzzerOn = ledState;
        if (buzzerOn) buzzerQuietOn();
        else buzzerOff();
      }
      setLED(ledState, false, false);
      break;
  }

  if ((now - lastSendTime > SEND_INTERVAL) || (systemOnline != lastSentOnlineState)) {
    if (systemOnline || (now - lastReconnectAttempt > RECONNECT_INTERVAL)) {
      lastSendTime = now;
      lastSentOnlineState = systemOnline;
      const char* statusStr = (currentState == QUIET) ? "QUIET" : (currentState == ALARM) ? "ALERT" : "LOUD";
      communicateWithServer(currentLevel, statusStr, false);
    }
  }

  display.clearDisplay();
  display.setTextColor(SSD1306_WHITE);
  
  if (currentState == ALARM) {
    display.setTextSize(2);
    display.setCursor(10, 24);
    display.print("BE QUIET");
  } else {
    display.setTextSize(1);
    display.setCursor(0, 0);
    display.print("Cnt:");
    display.print(soundCount);
    
    display.setCursor(70, 0);
    if (!systemOnline) {
      display.print("OFFLINE");
    } else {
      if (currentState == QUIET) display.print("LOW");
      else if (currentState == WARNING) display.print("WARNING");
      else if (currentState == CONFIRMING) display.print("CONFIRM");
    }

    display.setTextSize(3);
    display.setCursor(0, 10);
    display.print(currentLevel);

    if (accumulatedHighMs > 0) {
      int secIn = accumulatedHighMs / 1000 + 1;
      display.setTextSize(2);
      display.setCursor(86, 16);
      display.print(secIn);
      display.setTextSize(1);
      display.setCursor(106, 22);
      display.print("s");
    }

    display.setTextSize(1);
    display.setCursor(0, 36);
    display.print("Level:");
    display.drawRect(0, 46, 128, 8, SSD1306_WHITE);
    int barLen = currentLevel * 126 / 100;
    display.fillRect(1, 47, barLen, 6, SSD1306_WHITE);

    // Draw the dynamic tick marks
    int tickLow = LOW_THRESHOLD * 126 / 100;
    int tickHigh = HIGH_THRESHOLD * 126 / 100;
    display.drawLine(tickLow, 46, tickLow, 53, SSD1306_WHITE);
    display.drawLine(tickHigh, 46, tickHigh, 53, SSD1306_WHITE);
  }
  
  display.display();
}