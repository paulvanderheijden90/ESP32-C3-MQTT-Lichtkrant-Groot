# Print v1.1

100 × 60 mm, 2 lagen. Alle P2000-prints hebben deze maat, met de schroefgaten op dezelfde plek: 92 × 52 mm hart op hart, 4 mm van de rand.

![Aansluitschema](Lichtkrant-Groot-print-v1.1-aansluitschema.png)

> **Geen 230V aansluiten.** Het relais op deze print is voor maximaal 30V en 5A.

> **Nog niet gemaakt en getest.** Met de computer gecontroleerd: geen open verbindingen of kortsluitingen, en de schakeling is nagelopen. Print eerst `Lichtkrant-Groot-print-v1.1-ware-grootte.pdf` op 100% en leg je onderdelen erop. Bestel daarna het kleinste aantal.

## Anders dan v1.0

- Op de print staat nu meer uitleg: MQTT en NTFY bij de leds, en op de achterkant wat de leds en aansluitingen doen.
- 100 × 60 mm in plaats van 112 × 72 mm.
- De 5V- en GND-strip zijn weg. De ledprints krijgen 5V direct van de voeding.
- Onderdelen zijn verplaatst en de sporen zijn opnieuw gelegd. `U1` staat nu rechtop.
- `SCHERM KABEL` is weg. Er is 1 aansluiting voor een scherm: `SCHERM`.
- Onderdelen, waarden, pinnen en software zijn gelijk.
- De behuizing van v1.0 past niet.

## Aansluiten

- Eilanden `+5V` en `GND`: voeding van de print, draad van 0,75 mm² of dikker. Er zit geen beveiliging tegen omdraaien op.
- Elke ledprint krijgt een eigen paar draden naar de verdeelklemmen bij de voeding: 1 klem voor +5V, 1 voor GND.
- Zet een zekering van 2 A in de rode draad naar de print, vlak bij de verdeelklem. Neem samen maximaal 1 A uit de 5V-pinnen.
- Sluit GND op `LEDPRINT` altijd aan, maar de dikke GND-draad van de voeding eerst. Anders loopt de stroom van de leds door de dunne draad.
- Gebruik één voeding voor alles, zodat print en leds tegelijk aan en uit gaan.
- **Geen ESP op de print? Dan ook geen 5V op de ledprints.** Leds kunnen dan blijven branden en stukgaan.
- `LED 1` = MQTT, `LED 2` = ntfy.
- De rest staat in de [README van v1.0](../print/README.md#aansluiten).

## Bestellen

Upload `Lichtkrant-Groot-print-v1.1-gerber.zip`: 2 lagen, 100 × 60 mm, 1,6 mm dik, 1 oz koper, HASL loodvrij. Bij Aisler kan ook het `.kicad_pcb`-bestand.

## Solderen

De plaatjes in het soldeerplan van v1.0 kloppen niet meer: ga uit van de opdruk op deze print. Werk van laag naar hoog:

1. Weerstanden: R1 R2 = 220, R4 = 4k7, R6 R14 R15 = 1k, R11 R12 R13 = 100, R3 R5 R7 R8 R9 R16 R17 = 10k.
2. D1 (1N5819) en D2 (1N4007): streep aan de kant van de `K`.
3. IC-voet U1: **inkeping naar boven**, naar de USB-kant. De chip pas als laatste erin.
4. C2 en C3 (100 nF): maakt niet uit hoe om.
5. Q1 (BC557) en Q2 (SS8050): platte kant zoals getekend, hoogstens 8 mm hoog.
6. Pinnen, voetjes voor 1 ESP, relais K1 en schroefklem J4 (openingen naar de rand).
7. C1 (1000 µF): lange poot bij de `+`.
8. Meet tussen `+5V` en `GND`: geen blijvende piep. ESP en U1 zijn er dan nog uit.
