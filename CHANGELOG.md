# Changelog

## Alleen instellingen - 29 december 2026

- Nieuwe standaard voor de lichtsensor: licht boven `1000`, donker onder `700` (was `800` en `500`). Een bordje houdt na een update zijn oude grenzen. De nieuwe krijgt het door 1 keer te uploaden via USB.

## 1.0.2 - 28 december 2026

- Wordt het donker, dan staat dat nu meteen in de seriële monitor en op `esp/status/<APPARAAT>`. Eerst kwam die regel pas na `DONKER_SEC` (30 seconden). Wordt het eerder weer licht, dan zie je dat ook. Uitgaan doet hij nog steeds pas na `DONKER_SEC`.

## 1.0.1 - 28 december 2026

- De blauwe led op het bordje doet nu precies hetzelfde als LED 1: aan bij verbinding met MQTT, knipperen zonder wifi en stroboscoop bij een bericht. Zo zie je de status ook als de ESP los draait.
- Nieuwe print v1.0, in de map `print`: 100 × 60 mm, met de schroefgaten op dezelfde plek als bij de andere projecten. De 5V- en GND-strip zijn weg, er zijn 2 soldeereilanden voor de voeding. Er is nog 1 aansluiting voor een scherm. Er staat meer uitleg op, zoals MQTT en NTFY bij de leds. Alle eerdere printen, ook v1.0.1 en v1.1, zijn vervallen: bestel die niet. Het printnummer hoort bij de software: print v1.0 bij software 1.0.x.

## 1.0.0 - 24 december 2026

Eerste versie.

- Laat P2000-meldingen van de Pi zien op grote ledprints (TS-A20666) en een OLED, met leds, een relais en twee in- of uitgangen.
- Ontvangt via MQTT en ntfy tegelijk. De eerste telt.
- De Pi bepaalt per soort melding wat er gebeurt: voorrang, relais, uitgangen, herhalen, helderheid, nacht, stil en led-indicatie.
- Gebruikt van de Pi alleen `P2000/melding` en `P2000/status`.
- Haalt zelf een nieuwe versie op van GitHub en laat dat zien op het OLED en de lichtkrant. Werkt die niet, dan komt de vorige terug.
- Stuurt zijn status en logboek samen naar `esp/status/<APPARAAT>`.
- Wifi en logins staan apart in `geheim.h`. Het bordje bewaart zijn instellingen, een update verandert ze niet.
- Herstart zelf als hij vastloopt of een uur geen verbinding heeft. Te oude meldingen slaat hij over.
- Extern scherm (0,96 of 1,3 inch) op dezelfde pinnen als het schermpje van de C3, met draden of direct op de print. Een scherm van 0,96 inch valt helemaal binnen de print. Allebei tegelijk kan ook.
- Eerste print, behuizing en 3D-geprinte voorkant.
