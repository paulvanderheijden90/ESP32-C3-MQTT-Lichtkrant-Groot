# Print v1.0.1

Print voor de ESP32-C3, de levelshifter, het relais en alle aansluitingen. 112 × 72 mm, 2 lagen. Zelfde opbouw als print v1.0 van Lichtkrant Klein. De pinnen zijn gelijk aan die in de software.

![Aansluitschema](Lichtkrant-Groot-print-v1.0-aansluitschema.png)

> **Geen 230V aansluiten.** Het relais op deze print is voor maximaal 30V en 5A.

> **Nog niet gemaakt en getest.** De print is met de computer gecontroleerd (geen open verbindingen of kortsluitingen). Bestel eerst het kleinste aantal. Leg vóór het bestellen je eigen ESP op de afdruk op ware grootte.

## Bestanden

Op v1.0.1 staat meer uitleg dan op v1.0: bij de aansluitingen, en op de achterkant wat de leds betekenen. Alleen de opdruk is anders. Sporen, gaten en onderdelen zijn gelijk, dus de bestanden met v1.0 in de naam gelden ook voor v1.0.1.

| Bestand | Waarvoor |
| --- | --- |
| `Lichtkrant-Groot-print-v1.0.1.kicad_pcb` | ontwerp (KiCad), ook om te bestellen bij Aisler |
| `Lichtkrant-Groot-print-v1.0.1-gerber.zip` | bestellen bij bijvoorbeeld JLCPCB |
| `Lichtkrant-Groot-print-v1.0-soldeerplan.pdf` | **soldeerplan**, stap voor stap met plaatjes |
| [`BESTELLIJST.md`](BESTELLIJST.md) | **bestellijst met TinyTronics-links** |
| `Lichtkrant-Groot-print-v1.0-ware-grootte.pdf` | op papier printen om te passen, vóór je bestelt |
| `Lichtkrant-Groot-print-v1.0-onderdelen.csv` | dezelfde lijst als bestand |
| `Lichtkrant-Groot-print-v1.0-aansluitschema.pdf` | aansluitschema om te printen |
| `Lichtkrant-Groot-print-v1.0.1.png` | voor- en achterkant |

## Print bestellen

Upload `Lichtkrant-Groot-print-v1.0.1-gerber.zip` bij de printfabriek en kies:

| Instelling | Keuze |
| --- | --- |
| Lagen | 2 |
| Maat | 112 × 72 mm |
| Dikte | 1,6 mm |
| Koper | 1 oz |
| Afwerking | HASL loodvrij |
| Kleur | groen, zwart of wat je mooi vindt |
| Onderdelen laten plaatsen | nee |

De print is gemaakt met ruime maten: sporen vanaf 0,3 mm, tussenruimte 0,2 mm en gaten vanaf 0,4 mm. Dat valt binnen de standaardprijs van de meeste fabrieken. Kijk in het voorbeeld op de site of je de print met alle gaten en teksten ziet.

**Bij Aisler:** kies *Beautiful Boards*, 1.6mm, HASL Lead Free, 35 µm, groen met witte tekst. *Blitz Service* en 70 µm koper zijn niet nodig.

Zo herken je de goede versie: er staat `Q2 SS8050` op er is een aansluiting `SCHERM`, en `EXTRA PINNEN` heeft 4 rijen, met onderaan 5V.

## Welke ESP

De voetjes voor de twee bordjes liggen over elkaar, dus er past er maar **één**. Zet hem met de USB naar de rand. Soldeer alleen de twee voetjes die je nodig hebt.

| Plek | Bordje | Voetjes | Rijen uit elkaar | Linksboven, naast de USB | Rechtsboven |
| --- | --- | --- | --- | --- | --- |
| A | ESP32-C3 met 0,42" OLED | J1 en J2 | 17,78 mm | `5V` | `10` |
| B | ESP32-C3 Super Mini / Mini V1 | J12 en J13 | 15,24 mm | `5` | `5V` |

Zo kijk je: chip naar je toe, USB naar boven. **Vergelijk vóór het solderen alle cijfers op je bordje met die op de print.** Een C3 zonder scherm is vaak een Super Mini en hoort dan op plek B. Klopt de volgorde met geen van beide, gebruik dat bordje dan niet.

Sommige Super Mini's hebben een kleurenled op pin 8 of pin 10. Op pin 8 laat hij de status niet zien en flitst hij niet mee bij een melding, op pin 10 (het relais) kan hij willekeurig oplichten. Dat is niet erg.

## Aansluiten

| Plek op de print | Wat |
| --- | --- |
| Strip `IN` | 5V-voeding. Let op plus en min: er zit geen beveiliging op |
| Strip `P1` t/m `P8` | 5V en GND van elke ledprint, elk een eigen paar draden |
| Strip `VRIJ` (4×) | reserve |
| `LEDPRINT` | GND, DATA, STROBE en CLK naar de ingang van ledprint 1 (kant van IC12) |
| `SCHERM` | extern scherm. Zie [Extern scherm](#extern-scherm) |
| `SCHERM KABEL` | hetzelfde scherm, maar dan met een kabel. Volgorde: `GND 3V3 SDA SCL`. Gebruik maar 1 van de 2 plekken |
| `IN/UIT 1` | 5V, GND, pin 7 en 3,3V |
| `IN/UIT 2` | 5V, GND, pin 0 en 3,3V |
| `LED 1`, `LED 2` | `LED 1` = MQTT, `LED 2` = ntfy. Leds, zonder extra weerstand. Lange poot aan de + |
| `LDR` | lichtsensor, maakt niet uit hoe om |
| `COM` en `NO` | lamp of zoemer die aangaat bij een melding |
| `EXTRA PINNEN` | 0, 5, 6, 7, 8 en 9, elk met 3,3V, GND en 5V. Ook te gebruiken als je alleen extra voeding nodig hebt. **Nooit 5V op de IO-rij** |

**Jumper JP1** geeft de ESP 5V van de voeding. Haal hem eraf voordat je de USB-kabel insteekt.

**Zet nooit 5V op de print als er geen ESP in zit.** Dan kunnen leds continu blijven branden en stukgaan.

Pin 0 en 7 zijn ook van IN/UIT 2 en 1, pin 5 en 6 van het scherm. Pin 8 is de led op het bordje en pin 9 de BOOT-knop. Sluit dus niet twee dingen op dezelfde pin aan.

### IN/UIT 1 en 2

In `config.h` kies je per aansluiting met `INUIT_1` en `INUIT_2` of het een uitgang of een ingang is. De print blijft hetzelfde.

| Gebruik | Aansluiten |
| --- | --- |
| **Uitgang** (`0`, `1` of `2`) | module met VCC op `5V`, GND op `GND` en het signaal op de pin (`7` of `0`). Kies een module die **hoog-actief** is en op 3,3V schakelt |
| **Ingang met knop** (`3`) | knop tussen de pin en `3V3` |
| **Ingang met sensor** (`3`) | sensor op `3V3` of `5V` en `GND`, het signaal op de pin. Het signaal mag maximaal **3,3V** zijn |

**Zet nooit 5V op de pin**, dan kan de ESP stukgaan. De pin kan geen lamp of relaisspoel rechtstreeks aansturen. Neem samen maximaal ongeveer 1 A uit de 5V-pinnen en 0,1 A uit de 3,3V-pinnen: die 3,3V komt van het ESP-bordje.

### GND van ledprint 1

Ledprint 1 krijgt GND twee keer, en dat hoort zo. De dikke draad van `P1` is voor de stroom van de leds. De dunne draad van `LEDPRINT` hoort bij de signalen en voorkomt storing. Sluit ze op hetzelfde GND-punt aan. **Gebruik nooit alleen de dunne draad:** dan loopt alle stroom daardoorheen.

### Ledprints aan elkaar

| Ledprint 1, kant van blok 5 | Ledprint 2, kant van IC12 |
| --- | --- |
| `STR_OUT` | strobe in (pin 1 van IC12) |
| `CP_OUT` | klok in (pin 3 van IC12) |
| `D_OUT` | data in (pin 2 van IC12) |

En zo verder naar print 3 en 4. In de [voorkant](../voorkant/README.md) zitten de 4094-chips onder. Van voren gezien hangt de eerste print dan rechts, van achter gezien links. Zet daarbij `MATRIX_OMGEKEERD` op `1`.

## Extern scherm

Een scherm van 0,96 inch (SSD1306, 4 pinnen, I²C) past direct op `SCHERM` en **valt helemaal binnen de print**. De 4 witte hoekjes geven de plek aan (27,3 × 27,8 mm). Het hangt boven lage onderdelen, los van de C3 en de andere modules.

> **Op je scherm moet van links naar rechts `GND VCC SCL SDA` staan.** Staat er iets anders, gebruik dan draden en verbind naam met naam. Anders zijn plus en min omgedraaid en gaat het scherm stuk.

1. Soldeer een female header van 4 pinnen op `SCHERM`.
2. Laat Q1 en Q2 hoogstens 8 mm boven de print uitsteken: ze zitten onder het scherm.
3. Steek het scherm erop, met de pinnen boven. Ondersteun de onderkant met een stukje schuim of dubbelzijdig tape, zodat het geen soldeerpunten raakt.

- Het gebruikt pin 5 en 6, dezelfde als het schermpje van de C3. Je offert dus geen pinnen op. Het bordje ziet zelf welk scherm erop zit, en allebei tegelijk kan ook.
- **Een ander scherm, bijvoorbeeld 1,3 inch (SH1106):** past niet direct op de print. Verbind het met draden van hoogstens ongeveer 20 cm en zet `SCHERM_EXTERN` op `3` in `config.h`.
- **Zelf bedraden, bijvoorbeeld op `EXTRA PINNEN`:** `SCL` van het scherm op pin **5** en `SDA` op pin **6**. Dat is gekruist ten opzichte van het schermpje van de C3, en daardoor storen ze elkaar niet.
- De kastjes hebben geen venster voor een extern scherm.

## Waarom deze onderdelen

- **U1 (74AHCT125)**: de ESP geeft 3,3V, de ledprints willen minstens 3,5V zien. U1 maakt er 5V van.
- **R11, R12, R13 (100 Ω)**: dempen storing op de draden naar de ledprints.
- **R8 (10k)**: dooft in de meeste gevallen de leds als de ESP reset of een nieuwe sketch krijgt, en laat de ESP goed opstarten (pin 2).
- **R9 (10k)**: houdt de klok stil tijdens het opstarten.
- **R14, R15 (1k)**: begrenzen de stroom bij IN/UIT 1 en 2. **R16, R17 (10k)** houden de pin laag: een uitgang blijft uit tijdens het opstarten en een ingang zonder signaal is uit.
- **C3 (100 nF)**: vlak bij U1.

## Onderdelen

Zie de [bestellijst](BESTELLIJST.md).

## Solderen

Volg het [soldeerplan](Lichtkrant-Groot-print-v1.0-soldeerplan.pdf). Het belangrijkste:

- Diodes D1 en D2: streep aan de kant van de `K`.
- U1: inkeping naar links. Eerst de voet solderen, daarna de chip erin.
- Elco C1: lange poot bij de `+`.
- Q1 is een BC557, Q2 een SS8050: platte kant zoals getekend. De platte kanten wijzen van elkaar af, dat hoort zo.
- Gebruik je op Q2 toch een BC337, dan moet die andersom dan getekend.
- Meet vóór het aanzetten of er geen kortsluiting is tussen de 5V- en GND-strip, met de ESP er nog uit.
