// настройка дисплея
#include <LiquidCrystal.h>
LiquidCrystal lcd(13, 12, 11, 10, 9, 8);

// пины
#define POT_PIN A1
#define SENSOR_PIN A0
#define POMP_PIN 4
#define BUT_PIN 2

// настройка пинов
void setup() {                                                                                              
  lcd.begin(16, 2);
  pinMode(POT_PIN, INPUT);
  pinMode(SENSOR_PIN, INPUT);
  pinMode(POMP_PIN, OUTPUT);
  pinMode(BUT_PIN, INPUT);
}

// задаем переменные
void loop() {
  int button, pot, sensor;
  button = digitalRead(BUT_PIN);
  pot = analogRead(POT_PIN);
  sensor = analogRead(SENSOR_PIN);
// если кнопка не нажата, переключится в режим показа влажности
  if (button) {
    lcd.setCursor(0, 0);
    lcd.print("    WET NOW     ");
    lcd.setCursor(7, 2);
    lcd.print(sensor / 127);
// иначе переключиться в режим настройки порога полива
  } else {
    lcd.setCursor(0, 0);
    lcd.print("  POROG POLIVA  ");
    lcd.setCursor(7, 2);
    lcd.print(pot / 128);
  }

// управление помпой
  boolean pomp = (pot / 128 > sensor / 127);
  if (pomp) {
    digitalWrite(POMP_PIN, HIGH);
  } else {
    digitalWrite(POMP_PIN, LOW);
  }
}
