# Lichtkrant Groot 1.0.1

Alles wat alleen bij dit product hoort. Wifi, MQTT, ntfy en leds staan in [verbinding.md](verbinding.md), voorbeelden van alle berichten in [berichten.md](berichten.md).

## Wat doet hij

| Bericht | Lichtkrant | OLED | Leds | Relais en uitgangen |
| --- | --- | --- | --- | --- |
| melding | tekst loopt rond | tekst, 1 minuut | 10 s flitsen | aan |
| regionaal proefalarm | tekst loopt rond | tekst, 1 minuut | 10 s flitsen | **uit** |
| debug van de Pi | niets | tekst, 1 minuut | 10 s flitsen | uit |
| landelijke testoproep | niets | alleen de tijd | 3 trage flitsen | uit |

- Elke melding loopt minstens 1 keer helemaal voorbij, nieuwe wachten op hun beurt (hoogstens 20, en niet langer dan 10 minuten).
- Een uitruk van Steenbergen (`brwstb` of `homealarm`) gaat voor en blijft minstens een minuut staan.
- In het donker blijft alleen de laatste melding bewaard, of een uitruk van de laatste 10 minuten.
- Zonder melding staat rechts de klok, op de laatste 5 blokken.
- **Donker** (30 seconden): lichtkrant en relais en uitgangen blijven uit, **ook bij een uitruk**, tenzij de Pi `nacht` meestuurt. OLED en leds werken door.

**OLED in rust:** achter MQTT en ntfy staat `OK`, `WEG` of `UIT`, met de tijd van het laatste bericht. Bovenaan staat `Pi gestopt` of `Pi offline` als de ontvanger thuis niet werkt, en `LDR` in een gevuld vakje als het donker is. Rechtsboven staat de versie. Kijkt hij naar een update, dan staat er even `update?`. Bij een bericht zie je of het via MQTT, ntfy of allebei kwam.

De Pi bepaalt dit per soort melding, met het lijstje `DOEN` in `config.py` op de Pi:

| Woord | Wat de lichtkrant doet |
| --- | --- |
| `krant` | tekst over de lichtkrant |
| `oled` | tekst op het schermpje |
| `voorrang` | gaat voor andere meldingen en blijft langer staan |
| `relais-15` | relais 15 seconden aan, 1 tot en met 600 |
| `uit1-30`, `uit2-30` | uitgang 1 of 2 zo lang aan, wat er ook bij `INUIT` staat (alleen Lichtkrant Groot) |
| `herhaal-3` | tekst precies 3 keer voorbij, 1 tot en met 50. Alleen `voorrang` komt ertussen, daarna begint hij opnieuw |
| `helder-10` | helderheid 1 tot en met 10, alleen voor deze melding. Feller = meer stroom |
| `nacht` | lichtkrant, relais en uitgangen werken ook in het donker |
| `stil` | de leds flitsen niet |
| `led-indicatie` | alleen de leds, 3 keer traag. De andere woorden tellen dan niet |

## Aansluiten

![Aansluitschema](../print-v1.1/Lichtkrant-Groot-print-v1.1-aansluitschema.png)

| Van | Naar | Pin van de ESP32-C3 |
| --- | --- | --- |
| Ledprint klok (IC12 pin 3) | via 74AHCT125 | GPIO 4 |
| Ledprint data (IC12 pin 2) | via 74AHCT125 | GPIO 21 (`TX`) |
| Ledprint strobe (IC12 pin 1) | via 74AHCT125 | GPIO 2 |
| Ledprint 5V / GND | 5V-voeding, elke print een eigen paar draden | - |
| Relais (laag = aan) | ESP | GPIO 10 |
| IN/UIT 1 | ESP, 3,3V | GPIO 7 |
| IN/UIT 2 | ESP, 3,3V | GPIO 0 |
| LED 1, via 220 Ω | ESP, korte poot aan GND | GPIO 1 |
| LED 2, via 220 Ω | ESP, korte poot aan GND | GPIO 20 (`RX`) |
| LDR | tussen 3V3 en GPIO 3, met 10 kΩ van GPIO 3 naar GND | GPIO 3 |
| Schermpje van de C3 | zit op het bordje | GPIO 5 (SDA), 6 (SCL) |
| Extern scherm, naar keuze | ESP, gekruist | GPIO 5 (**SCL**), 6 (**SDA**) |

Volgende ledprint: `CP_OUT`, `STR_OUT` en `D_OUT` naar klok, strobe en data. De weerstanden en de 74AHCT125 zitten op de [print](../print-v1.1/README.md).

**Let op**

- **Nooit 5V op de ledprints zonder werkende ESP.** Leds kunnen dan continu branden en stukgaan.
- **Nooit 5V op de pin van IN/UIT.** De ESP kan maar 3,3V hebben.
- **Geen 230V op de print.** Relais: maximaal 30V en 5 A.
- Haal jumper JP1 eraf voordat je USB insteekt.
- Begin met 1 ledprint en meet de stroom met de opdracht `matrix` voordat je de voeding kiest.

## Instellingen

Deel PRODUCT in `config.h`:

| Instelling | Standaard | Wat |
| --- | --- | --- |
| `MATRIX_MODULES` | `20` | aantal blokken, 5 per ledprint |
| `MATRIX_INDELING` | `0` | bedrading van de prints: `0`, `2`, `8` of `10` |
| `MATRIX_HELDER` | `7` | helderheid 1 tot en met 10, feller = meer stroom |
| `MATRIX_NAAD` | `0` | `1` = ruimte tussen de blokken telt mee |
| `MATRIX_OMGEKEERD` | `0` | `1` = beeld 180° draaien |
| `MATRIX_KLOK` | `1` | klok aan of uit |
| `MATRIX_SCROLL_MS` | `50` | snelheid, lager is sneller |
| `MELDING_HERHALEN` | `1` | `0` = 1 keer voorbij |
| `MELDING_MINUTEN` | `1` | zo lang loopt een melding rond, `0` = blijven lopen |
| `INUIT_1`, `INUIT_2` | `1`, `2` | uitgang: `0` alleen met opdracht, `1` elke melding, `2` alleen met voorrang. `3` = ingang |
| `UITGANG_SECONDEN` | `15` | zo lang gaan de uitgangen aan |

Een uitgang stuurt een relais- of MOSFET-module die hoog-actief is en op 3,3V schakelt. Een knop komt tussen de pin en 3V3.

## Opdrachten

Naast die voor [alle bordjes](berichten.md#alle-bordjes):

| Opdracht | Wat |
| --- | --- |
| `test` | testoproep nadoen |
| `debug <tekst>` | debugbericht nadoen |
| `melding <tekst>` | melding nadoen, met relais |
| `uitruk <tekst>` | uitruk Steenbergen nadoen, gaat voor |
| `proef <tekst>` | regionaal proefalarm nadoen, zonder relais |
| `doe krant,helder-10,herhaal-3 Proef` | zelf woorden kiezen en proberen |
| `matrix` | 3 seconden alles aan, dan op elk blok zijn nummer |
| `helder 5` | helderheid 1 tot en met 10, wordt onthouden |

## Problemen

| Wat je ziet | Wat je doet |
| --- | --- |
| Lichtkrant donker | is het licht genoeg? Kijk met `ldr` en `status` |
| Tekst onleesbaar op alle prints | probeer `MATRIX_INDELING` 0, 2, 8 en 10 |
| Vanaf 1 print gaat het mis | controleer `STR_OUT`, `CP_OUT` en `D_OUT` van de print ervoor |
| `matrix`: links staat geen 1 | `MATRIX_MODULES` of de volgorde van de prints klopt niet |
| Willekeurige leds | GND naar ledprint 1, kortere draden, controleer U1 |
| Start steeds opnieuw | voeding te zwak of draden te dun, zet de helderheid lager |
| Extern scherm blijft zwart | staat er `GND VCC SCL SDA` op het scherm? Bij zelf bedraden: `SCL` op pin 5, `SDA` op pin 6. Het logboek zegt bij het starten `extern scherm gevonden` |
| Extern scherm: sneeuw of een rare rand | zet `SCHERM_EXTERN` op `2` (0,96 inch) of `3` (1,3 inch) |
| Ingang reageert niet | staat `INUIT_1` of `INUIT_2` op `3`? |
