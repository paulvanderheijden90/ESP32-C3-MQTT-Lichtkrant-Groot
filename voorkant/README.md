# Voorkant

Zwarte voorplaat om te 3D-printen. De rest valt in het gat in de plank. De ledprints, de 2 leds en de LDR klikken er van achter in. Van voren ligt er een rode plaat plexiglas van 4 mm in, gelijk met de voorkant.

![Voorkant](img/voorkant.png)

**Print eerst `stl/proefstuk.stl` en pas een ledprint.** Het proefstuk is een uiteinde van de echte voorkant met 2 blokken. Je past er de klik, de afstand tussen de blokken, de 2 leds, de LDR en het plexiglas mee.

![Proefstuk](img/proefstuk.png)

Zo test je het:

1. Druk de leds en de LDR van achter in hun houder. De LDR hoort in het grootste gat.
2. Leg een stukje plexiglas van 4 mm van voren in de opening.
3. Klik van achter de 2 blokken aan de `STR_OUT`-kant van een ledprint erin, met de 4094-chips boven. Aan de open kant hoort het zwarte randje tussen blok 2 en 3 te vallen.

Op de echte voorkant zit de LDR aan de andere kant dan de leds.

Deze maten zijn nagemeten: de print (226 × 87 mm), de blokken (53 × 38 mm), de diepte (13 mm) en de afstand van de bovenkant van de print tot een blok (15 mm). Deze twee zijn geschat:

| In `voorkant.scad` | Nu | Wat je meet |
| --- | --- | --- |
| `steek` | 45,72 mm | van het begin van een blok tot het begin van het volgende |
| `print_dik` | 1,6 mm | dikte van de groene print |

Klopt er iets niet, pas het dan aan in [OpenSCAD](https://openscad.org), kies bij `deel` het onderdeel en maak een nieuwe STL.

## Maten voor 20 blokken (4 ledprints)

| | |
| --- | --- |
| Buitenmaat voorplaat | 988,4 × 125 mm |
| **Gat in de plank** | **966 × 102 mm** |
| Uitsteek voor de plank | 5,7 mm |
| **Plaat plexiglas** | **920 × 61 × 4 mm** |

Zaag het gat pas als het proefstuk past: andere maten geven een ander gat. OpenSCAD toont de juiste maten onderaan het scherm.

## Printen

| Bestand | Aantal | Wat | Maat |
| --- | --- | --- | --- |
| `stl/proefstuk.stl` | 1 | 2 blokken met klik, 2 leds en LDR, om te passen | 129 × 125 × 23 mm |
| `stl/links.stl` | 1 | 2 blokken met de LDR | 129 × 125 × 23 mm |
| `stl/midden.stl` | 5 | 3 blokken | 137 × 125 × 23 mm |
| `stl/rechts.stl` | 1 | 3 blokken met de 2 leds | 175 × 125 × 23 mm |

Zwart PETG, 0,2 mm, 4 wanden, voorkant op het bed. **Zet support aan, alleen vanaf het bed.** Dat is nodig onder de rand waar het plexiglas op komt te liggen. Alles past op een bed van 180 × 180 mm. PLA kan ook, maar de lipjes breken dan sneller.

## In elkaar zetten

1. Leg de delen met de voorkant naar beneden tegen elkaar: rechts, 5 × midden, links. Van achter gezien zit rechts dus links.
2. Klik de 4 ledprints erin, met de 4094-chips aan de bovenkant. De prints lopen over de naden heen en houden de delen bij elkaar.
3. Druk de leds (3 mm) en de LDR in hun houder. Zit er een los, gebruik dan een drupje lijm.
4. Schuif het geheel in het gat en schroef het van voren vast met schroeven van 3 mm met platte kop.
5. Leg de plaat plexiglas er als laatste in. Plak hem vast met een paar stukjes dun dubbelzijdig tape van 3 mm breed op de rand. Geen secondelijm: die maakt plexiglas wit.

## Plexiglas

Laat de plaat zagen op **920 × 61 mm**, 4 mm dik. De opening is 1,2 mm langer en 0,8 mm hoger. Meet de opening na als alle delen aan elkaar zitten, vóór je de plaat bestelt.

Achter het plexiglas zie je een lange opening. Bij elke naad zit een zwarte verbinding van 5 mm breed. Die valt tussen twee blokken en houdt de delen heel. Is de tekst te donker, zet dan de helderheid hoger met de opdracht `helder 9`.

Andere plaat? Pas `ruit`, `ruit_l` en `ruit_h` aan. Met `ruit = 0` krijg je weer losse vensters zonder plaat.

![Achterkant](img/achterkant.png)

Andere leds? Zet `led_d` op 5. Meer of minder prints? Zet `blokken` op 5, 10, 15 en zo verder.
