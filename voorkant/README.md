# Voorkant

Zwarte voorplaat om te 3D-printen, voor in een gat in de plank. De ledprints klikken er van achter in. De 2 leds en de LDR steek je er van achter in. Van voren ligt er een rode plaat plexiglas van 4 mm in, gelijk met de voorkant.

![Voorkant voor 20 schermen](img/voorkant.png)

**In 3D bekijken:** download de map `3d/voorkant` of `3d/proefstuk` en open `index.html` in je browser (internet nodig). Je kunt het model draaien, inzoomen en uit elkaar halen.

- Render van de voorkant: [render-voorkant.png](img/render-voorkant.png)
- Render van het proefstuk, stap voor stap: [render-proefstuk.png](img/render-proefstuk.png)

## Maten

| | 5 schermen (1 ledprint) | 20 schermen (4 ledprints) |
| --- | --- | --- |
| Buitenmaat | 302,6 × 125 mm | 988,4 × 125 mm |
| **Gat in de plank** | **280 × 102 mm** | **966 × 102 mm** |
| **Plexiglas, 4 mm dik** | **234 × 61 mm** | **920 × 61 mm** |
| Uitsteek voor de plank | 5,7 mm | 5,7 mm |
| Schroeven en dopjes | 10 | 30 |

Leg de delen eerst tegen elkaar en meet de opening na. Zaag en bestel daarna pas.

## Printen

De bestanden zijn klaar voor een bed van 256 × 256 mm. Zet skirt en brim uit: een bed is tot 252 mm diep. De dopjes liggen er al bij.

**Eerst testen:** print `stl/proefstuk/alles-in-1.stl`, 1 keer, met support vanaf het bed. Dat zijn 2 stukken van 103 mm hoog, elk met 1 clipje onder, 1 boven en 1 letter. Print `stl/proefstuk/letters.stl` apart in wit. Test hiermee:

- **Zwaluwstaarten:** leg de stukken plat op tafel, voorkant naar beneden, en druk het stuk met de staarten van bovenaf in het andere stuk tot het klikt.
- **Clips:** klik de ledprint er een paar keer in en uit.
- **Letters:** druk de B en de R van voren in de uitsparingen.

![Proefstuk van achter](img/proefstuk.png)

![Proefstuk van voren, met de losse letters](img/proefstuk-voor.png)

**5 schermen:** print `stl/5-schermen/alles-in-1.stl`, 1 keer.

**20 schermen:** print deze 4 bedden, elk 1 keer.

| Bestand | Wat |
| --- | --- |
| `stl/20-schermen/bed-1.stl` | deel 1 (met de 2 leds), deel 7 (met de LDR) en 10 dopjes |
| `stl/20-schermen/bed-2.stl` | deel 2, deel 3 en 10 dopjes |
| `stl/20-schermen/bed-3.stl` | deel 4, deel 5 en 10 dopjes |
| `stl/20-schermen/bed-4.stl` | deel 6 |

Op bed 1, 2 en 3 ligt het laagste nummer vooraan. Schrijf de nummers meteen achterop: de delen lijken op elkaar, maar zijn niet gelijk.

Kleiner bed? In de map `los/` staat elk deel apart, dat past op 180 × 180 mm. Losse dopjes staan in `stl/dopjes.stl` (10 stuks).

![Bed 1 voor 20 schermen](img/bed-1.png)

## Instellingen

Zwart PETG, 0,2 mm, 4 wanden, voorkant op het bed. **Zet support aan, alleen vanaf het bed.** Dat is nodig onder de rand waar het plexiglas op ligt en onder de zwaluwstaarten. Haal ook het support uit de schroefgaten. PLA kan, maar de clips breken dan sneller.

## Witte letters

Onder het scherm staat BRANDWEER STEENBERGEN, in letters van 8,6 mm hoog. De letters print je los en druk je erin, net als de dopjes.

1. Print `stl/letters.stl`, 1 keer, in wit PETG, 0,2 mm, zonder support. Dat zijn alle 20 letters, voor 5 en voor 20 schermen. De kant die je ziet ligt op het bed.
2. Zet in de voorkant geen support in de uitsparingen van de letters (support blokkeren in je slicer). In de gaatjes van A, B, D en R staan kleine zwarte eilandjes: maak het bed goed schoon en kijk of die in de eerste laag blijven plakken.
3. Druk de letters van voren in de uitsparingen. Zit er een los, zet hem dan vast met een klein beetje lijm.

Andere tekst: verander `tekst` in `voorkant.scad`, alleen hoofdletters en cijfers. Maak daarna ook de letters opnieuw met `deel = "letters"`. Geen tekst: zet `tekst` op `""`. De vorm en de speling staan in `letters.scad`, dat bestand hoort in dezelfde map.

## In elkaar zetten

![Achterkant voor 5 schermen](img/5-schermen.png)

1. Leg de delen met de voorkant naar beneden op een vlakke tafel, op nummer. Van achter gezien zit deel 1 links. Druk de zwaluwstaarten van deel 2 van bovenaf in deel 1 tot ze klikken, daarna deel 3 in deel 2, enzovoort. Haal eerst het support onder de staarten weg.

   ![Zwaluwstaarten](img/verbinding.png)

2. **Leds (5 mm):** duw ze van achter in de 2 ronde gaten, tot ze niet verder gaan. De led steekt niet uit. Aan de voorkant zie je een gat van 3 mm.
3. **LDR:** duw hem van achter in het ovale gat aan de andere kant. De platte kanten van de LDR horen boven en onder. De LDR kijkt naar voren, de pootjes naar achter.
4. **Ledprints:** de 4094-chips aan de onderkant. De eerste print, met de draden naar de ESP, zit van achter gezien links, bij de 2 leds. Zet de bovenrand onder de clips en druk dan de onderkant vast, clip voor clip. De print rust op de ribbels naast de onderste clips, die dragen het gewicht. Eruit: duw de clips onder naar buiten en kantel de print omhoog.
5. Schuif het geheel in het gat en schroef het vast met schroeven van 3 mm met platte kop (kop hoogstens 6,6 mm). Druk de dopjes erin, gladde kant naar voren.
6. Leg het plexiglas er als laatste in, met een paar stukjes dun dubbelzijdig tape van 3 mm breed op de rand. Geen secondelijm: die maakt plexiglas wit.

Zet in `config.h` `MATRIX_OMGEKEERD` op `1`, want de prints zitten met de chips onder. Zet `MATRIX_MODULES` op het aantal schermen: `5` of `20`.

![Doorsnede met de clips](img/klik.png)

## Aanpassen

Open `voorkant.scad` in [OpenSCAD](https://openscad.org), kies `blokken` (5 of 20) en `deel` (`1` t/m `7`, `bed1` t/m `bed4`, `proefstuk`, `letters` of `proefletters`), en maak een nieuwe STL. Met `deel = "controle"` zie je of er iets botst: het beeld moet leeg zijn.

| Klopt niet | Verander |
| --- | --- |
| Led te strak of te los | `led_klem`, nu 0,05 mm per kant |
| LDR te strak of te los | `ldr_klem`, nu 0,1 mm per kant |
| Dopje te los of te strak | `dop_klem`, nu 0,1 mm |
| Zwaluwstaart te strak of te los | `staart_ruim`, nu 0,1 mm per kant |
| Zwaluwstaart klikt te zwaar of te licht | `staart_klik`, nu 0,25 mm |
| Letters te strak of te los | `letter_klem` in `letters.scad`, nu 0 mm. Strakker: -0,05, losser: 0,05 |
| Clips te zwaar of te licht | `klik_dik`, nu 1,6 mm (dunner = lichter) |
| Print schiet los of gaat er niet in | `klik_haak`, nu 1,2 mm |
| Print past niet tussen de ribbels | `ribbel_ruim`, nu 0,2 mm, altijd kleiner dan `klik_ruim` |

Nagemeten: ledprint 226 × 87 × 1,6 mm, scherm 53 × 38 mm, 45,72 mm van scherm tot scherm, 13 mm van de voorkant van een scherm tot de print, 19 mm van scherm tot rand aan de chipkant en 14 mm aan de andere kant.
