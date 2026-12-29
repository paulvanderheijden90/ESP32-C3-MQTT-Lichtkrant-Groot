# OUD - ESP32-C3 MQTT Lichtkrant Groot

> **Deze repo is oud en wordt niet meer bijgewerkt.** Gebruik [ESP32-C3-MQTT-P2000LICHTKRANT](https://github.com/paulvanderheijden90/ESP32-C3-MQTT-P2000LICHTKRANT) en kies daar `GROOT`.

Grote P2000-lichtkrant met ledprints TS-A20666 op een ESP32-C3. Krijgt de meldingen van [Rpi-P2000-home](https://github.com/paulvanderheijden90/Rpi-P2000-home) (privé).

**Versie 1.0.2** · verbindingscode 1.0.2

![Voorkant](voorkant/img/voorkant.png)

> **Stand van zaken:** scrollende tekst werkt op een echte ledprint met een Arduino Nano. De ESP32-code compileert, maar is nog niet op echte hardware getest. De print, voorkant en behuizing zijn nog niet gemaakt.

## Documentatie

| Wat | Waar |
| --- | --- |
| Verbinding: wifi, MQTT, ntfy, leds en storingen | [docs/verbinding.md](docs/verbinding.md) |
| Berichten: voorbeelden van alles wat je kunt sturen | [docs/berichten.md](docs/berichten.md) |
| Product: aansluiten, instellen en opdrachten | [docs/product.md](docs/product.md) |
| Print v1.0: solderen en bestellen | [print/](print/README.md) en [bestellijst](print/BESTELLIJST.md) |
| 3D-geprinte voorkant | [voorkant/](voorkant/README.md) |
| 3D-geprint kastje voor de print | [behuizing/](behuizing/README.md) |
| Uitleg op 1 A4, om op te hangen | [handleiding-kazerne.pdf](docs/handleiding-kazerne.pdf) |
| Wijzigingen | [CHANGELOG.md](CHANGELOG.md) |

## Installeren

1. Installeer in de Arduino IDE **esp32** van Espressif, versie 3.3 of hoger. Kies het bord *ESP32C3 Dev Module*.
2. Zet **USB CDC On Boot** op *Enabled*. Zet **Partition Scheme** op *Huge APP (3MB No OTA/1MB SPIFFS)*, anders krijg je de fout `Sketch too big`. Updates via wifi blijven werken: de map heeft een eigen indeling (`partitions.csv`).
3. Installeer de bibliotheken **WebSockets** (Markus Sattler), **ArduinoJson** (7), **U8g2** en **PubSubClient** (Nick O'Leary).
4. Kopieer `lichtkrant_groot/geheim.example.h` naar `lichtkrant_groot/geheim.h` en vul de regels met `<<<` in: wifi, logins, ntfy-kanaal en een eigen naam bij `APPARAAT`. Kijk daarna of `config.h` klopt voor dit bordje.
5. Haal eerst de 5V en jumper JP1 los. Steek dan pas de USB-kabel in.
6. Klik op *Verify* en daarna op *Upload*. Lukt dat niet: houd **BOOT** vast, druk op **RESET**, laat **BOOT** los en probeer opnieuw.
7. Haal USB los, zet JP1 terug en zet de voeding aan. LED 1 en LED 2 horen allebei te branden.

**Bijwerken** gaat vanzelf: bij elke start en als de wifi terugkomt haalt het bordje een nieuwe versie van GitHub. Zie [verbinding.md](docs/verbinding.md#bijwerken). Alleen de eerste keer moet via USB.

## Nieuwe versie uitbrengen

1. Verander de code en probeer hem via USB op één bordje.
2. Maak `VERSIE` in `lichtkrant_groot/lichtkrant_groot.ino` hoger, bijvoorbeeld van `1.0.0` naar `1.0.1`. Zet het in `CHANGELOG.md`.
3. Zet het op `main`. GitHub bouwt hem in een paar minuten (tabblad *Actions*).
4. Herstart de bordjes, of stuur de opdracht `update`.

> Een extra naast de pieper, geen vervanging. Zonder stroom of internet komt er niets binnen.
