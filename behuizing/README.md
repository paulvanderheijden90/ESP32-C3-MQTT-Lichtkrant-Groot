# Behuizing voor de print

> **Past niet op de huidige print.** Deze behuizing is gemaakt voor een eerdere print van 112 × 72 mm. Print v1.0 is 100 × 60 mm en heeft de schroefgaten op een andere plek.

Onderbak met klikdeksel. De print klikt in de bak, de kabels liggen in sleuven en het deksel klikt erop. Geen schroeven nodig, behalve om hem op te hangen.

![Behuizing](img/behuizing.png)

## Printen

| Bestand | Aantal | Maat |
| --- | --- | --- |
| `stl/bak.stl` | 1 | 152,8 × 98,8 × 34 mm |
| `stl/deksel.stl` | 1 | 126,8 × 98,8 × 13,2 mm |
| `stl/letters.stl` | 1, in wit | 12 losse letters |

PETG, 0,2 mm, 4 wanden, 20 % vulling, zonder support. De bestanden liggen al goed op het bed: het deksel op zijn kop. PLA kan, maar de lipjes breken dan sneller. Dicht is het kastje 36,4 mm hoog.

## In elkaar zetten

![Onderdelen](img/onderdelen.png)

1. Knip de pootjes aan de onderkant van de print kort af (maximaal 4 mm).
2. Schroef de bak vast door de 4 ogen (gaten 4,5 mm, 139,8 × 68 mm uit elkaar).
3. Druk de print over de 4 pennetjes tot hij onder de klemmetjes klikt. De 5V-strip hoort bij de brede sleuf.
4. Leg de kabels in de sleuven en zet ze met een tie-wrap vast aan het ribje erachter.
5. Druk de witte letters in het deksel: LICHTKRANT en 5V.
6. Druk het deksel erop tot de 4 lipjes in de vensters klikken.

| Sleuf | Voor | Maat |
| --- | --- | --- |
| lange kant bij de 5V-strip | voeding en ledprints | 44 × 9 mm |
| lange kant bij de stekkers | data, leds, LDR en scherm | 28 × 7 mm |
| korte kant bij het relais | lamp of zoemer | 14 × 7 mm |

**Openen:** duw met een kleine schroevendraaier door een venster het lipje naar binnen en til die kant van het deksel op.

**USB:** haal het deksel eraf. Dat moet toch, want jumper JP1 moet er dan ook af. Het schermpje op de ESP zie je alleen met het deksel open.

De letters zijn dezelfde als op de voorkant, de vorm staat in `voorkant/letters.scad`.

Nog niet geprint en getest. Boven de print is 24 mm vrij. Heb je hogere stekkers, verander dan `boven` in `behuizing.scad`. Klikt het deksel te strak of te los, verander `lip_haak`.
