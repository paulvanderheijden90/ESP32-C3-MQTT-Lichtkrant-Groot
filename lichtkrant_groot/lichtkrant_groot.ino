/*
  Lichtkrant Groot: P2000-melder voor ESP32-C3 met grote ledprints (TS-A20666)

  Krijgt de meldingen van de Raspberry Pi (Rpi-P2000-home) via MQTT en ntfy tegelijk; de eerste
  telt. Zet ze op de lichtkrant en het OLED, laat de leds flitsen en schakelt relais en uitgangen.
  Haalt bij elke start en als de wifi terugkomt zelf een nieuwe versie op van GitHub.

  algemeen.h    wifi, MQTT, ntfy, logboek, lichtsensor, leds en opdrachten   gelijk in alle projecten
  bijwerken.h   nieuwe versie ophalen                                        gelijk in alle projecten
  lichtkrant.h  meldingen, wachtrij, klok, OLED en relais                    gelijk bij Klein en Groot
  ledprint.h    aansturing van de ledprints
  dit bestand   de rest, zoals de helderheid

  Bordjes: ESP32-C3 met 0,42" OLED of ESP32-C3 Super Mini. De pinnen zijn gelijk.
  Bibliotheken: WebSockets (Links2004), ArduinoJson 7, U8g2, PubSubClient
  Wifi en logins: geheim.h. De rest: config.h. Uitleg: docs/
*/

#define PROJECT     "Lichtkrant Groot"
#define VERSIE      "1.0.0"       // hoger maken = alle bordjes halen hem op
#define UPDATE_REPO "ESP32-C3-MQTT-Lichtkrant-Groot"

#include <SPI.h>
#define HEEFT_INUIT 1
#define UPDATE_PAUZE_MS 800      // het beeld moet uit zijn tijdens het schrijven, dus om de 10% even tonen
#include "algemeen.h"

#define KRANT_BLOK  5            // een blok is 5 x 7
#define KRANT_RIJEN 7
#define KRANT_KLOK  5            // klok op de laatste 5 blokken
#define KRANT_MAX   (60 * 5)

GETAL(scherm,     SCHERM,           0, 3)
GETAL(modules,    MATRIX_MODULES,   5, 60)
GETAL(indeling,   MATRIX_INDELING,  0, 10)
GETAL(helder,     MATRIX_HELDER,    1, 10)
GETAL(naad,       MATRIX_NAAD,      0, 1)
GETAL(omgekeerd,  MATRIX_OMGEKEERD, 0, 1)
GETAL(klokAan,    MATRIX_KLOK,      0, 1)
GETAL(scrollMs,   MATRIX_SCROLL_MS, 10, 200)
GETAL(herhalen,   MELDING_HERHALEN, 0, 1)
GETAL(minuten,    MELDING_MINUTEN,  0, 60)
static_assert(MATRIX_MODULES % 5 == 0, "MATRIX_MODULES in config.h moet een veelvoud van 5 zijn (een ledprint = 5 blokken)");
static_assert((MATRIX_INDELING & ~10) == 0, "MATRIX_INDELING in config.h moet 0, 2, 8 of 10 zijn");

#include "lichtkrant.h"
#include "ledprint.h"

const int PIN_CLK = 4, PIN_DATA = 21, PIN_STROBE = 2;   // ledprints, via de 74AHCT125

int  krantLetter(uint8_t c, uint8_t* k) { return ledprint::teken(c, k); }
void krantUit(const uint8_t* b) { ledprint::toon(b); }
void krantAan(bool aan) { ledprint::aan(aan); }
void krantHelder(int stand) { ledprint::zetHelder(stand ? stand : helder); }

// De helderheid is ook met een opdracht in te stellen. Een andere waarde in config.h gaat voor.
Preferences geheugen;
void helderLaden() {
  if (!geheugen.begin("lichtkrant", false)) return;
  if (VIA_USB && geheugen.getUChar("config", 0) != MATRIX_HELDER) {
    geheugen.putUChar("config", MATRIX_HELDER);
    geheugen.putUChar("helder", MATRIX_HELDER);
  }
  helder = constrain((int)geheugen.getUChar("helder", helder), 1, 10);
}

bool krantOpdracht(const String& opdracht, const String& rest) {
  if (opdracht == "help") logf("OPDRACHT", "  helder <1-10>   helderheid instellen, wordt onthouden");
  if (opdracht != "helder") return false;
  int h = rest.toInt();
  if (h < 1 || h > 10) logf("OPDRACHT", "helderheid is %d, kies 1 tot en met 10, bijvoorbeeld: helder 5", helder);
  else {
    helder = h;
    ledprint::zetHelder(helder);
    bool ok = geheugen.putUChar("helder", helder) == 1;
    logf("OPDRACHT", "helderheid %d%s", helder, ok ? ", onthouden" : ", FOUT: niet onthouden na een herstart");
  }
  return true;
}
void krantInfo() { logf("INFO", "helderheid %d, indeling %d", helder, indeling); }

void setup() {
  lichtkrantPinnen();            // eerst relais en leds: na een reset mag er niets blijven branden
  helderLaden();
  bool ok = ledprint::begin(modules, indeling, PIN_CLK, PIN_DATA, PIN_STROBE, helder);
  algemeenMonitor();
  if (!ok) logf("START", "FOUT: de lichtkrant start niet (timer of SPI)");
  lichtkrantStart();
}

void loop() { lichtkrantLoop(); }
