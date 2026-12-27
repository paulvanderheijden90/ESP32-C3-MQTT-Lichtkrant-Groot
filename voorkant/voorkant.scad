// =====================================================================
//  Voorkant voor de grote lichtkrant: ledprints TS-A20666 (226 x 87 mm)
//  - alleen een voorplaat, de rest valt in het gat in de plank
//  - een eigen venster per blok, met van voren één plaat plexiglas van 4 mm erin
//  - de ledprints klikken er van achter in (veerlipjes langs de lange kanten, met een vaste aanslag ernaast)
//  - bij elk lipje steekt die aanslag door als ribbel, even hoog als de haak: daar rust de ledprint op als het scherm rechtop staat
//  - de delen klikken aan elkaar met zwaluwstaarten: van achter erin, van voren niet te zien
//  - links de LDR, rechts 2 leds van 5 mm, ook van achter in te klikken
//  Printen: voorkant op het bed, zwart PETG, support alleen vanaf het bed (onder de rand voor het plexiglas).
//  Links en rechts = zoals je ervoor staat. Let op: van voren gezien loopt x van rechts naar links.
// =====================================================================

include <letters.scad>

/* [Lichtkrant] */
blokken    = 20;     // 5 per ledprint: 5, 10, 15 of 20
per_deel   = 3;      // blokken per printdeel (3 past op een bed van 180 mm)


/* [Ledprint - MEET NA!] */
blok_b     = 38.1;   // breedte van een blok
blok_h     = 53.3;   // hoogte van een blok
steek      = 45.72;  // hart op hart van twee blokken: 18 x 2,54 mm, nagemeten op een foto over 5 blokken
blok_diep  = 13;     // voorkant van het blok tot de groene print
print_b    = 226;    // breedte van de groene print
print_x    = 0.5;    // begin van de groene print, geteld vanaf de naad voor blok 1
print_h    = 87;     // hoogte van de groene print
print_dik  = 1.6;    // dikte van de groene print
blok_boven = 14.2;   // bovenkant print tot bovenkant blok, de 4094-chips zitten ONDER (y = 0), daar is 19,5 mm

/* [Plaat plexiglas] */
ruit       = 4;      // dikte van de plaat, 0 = geen plaat maar een los venster per blok 
ruit_l     = floor(blokken * steek + 5.6);   // lengte van de plaat, gaat mee met het aantal blokken
ruit_h     = 61;     // hoogte van de plaat
ruit_ruim  = 0.2;    // extra diepte voor tape of lijm
ruit_rand  = 1.5;    // dikte van de rand waar de plaat op ligt
zijrand    = 0.4;    // zo ver valt de balk tussen twee blokken links en rechts over een blok
spijl      = 2.4;    // halve dikte van de ribbe achter elke balk tussen twee blokken

/* [Voorplaat] */
plaat_dun  = 3;      // dikte zonder plexiglas, en bij de leds en de LDR
lip        = 1.2;    // rand voor het blok langs
overlap    = 0.8;    // zo ver valt die rand over het blok
speling    = 0.4;    // ruimte rond een blok, per kant
flens      = 12;     // rand die op de plank ligt
eindvak    = 18;     // extra stuk links (LDR) en rechts (leds)
afschuin   = 1;

/* [Klik van de ledprint] */
klik_b     = 12;     // breedte van een lipje
klik_dik   = 1.6;    // dikte van halverwege tot aan de haak, daar buigt het lipje
klik_voet  = 4.0;    // dikte onderaan, van daar loopt het lipje taps tot halverwege
klik_haak  = 1.2;    // zo ver valt de haak van een lipje over de print
klik_ruim  = 0.3;    // speling langs en achter de print
klik_hoek  = 9.5;    // hart van het eerste lipje aan de chipkant van elke ledprint, naast de aansluiting

/* [Aanslag waar de print op ligt] */
steun_b    = 4;      // breedte, links en rechts van elk lipje
steun_hoek = 2;      // breedte bij het verplaatste lipje in de hoek
steun_in   = 1.2;    // zo ver steekt hij onder de print. Aan de chipkant zitten soldeerpunten op 2,6 mm van de rand
ribbel_ruim = 0.2;   // speling tussen de ribbel en de rand van de print, per kant. Houd dit kleiner dan klik_ruim, dan draagt de ribbel het gewicht

/* [Opstaande rand in het gat] */
rand_af    = 5;      // afstand tot de print, ruimte voor de lipjes
rand_dik   = 2;
rand_hoog  = 10;

/* [Zwaluwstaarten tussen de delen] */
staart_l    = 4.5;   // lengte
staart_hals = 3.5;   // breedte bij de naad
staart_b    = 9;     // breedte aan het eind
staart_ruim = 0.1;   // speling op de schuine kanten. Gaat hij er niet in: hoger, te los: lager
staart_klik = 0.25;  // zo ver steekt het klikribbeltje uit, 0 = geen klik
staart_voor = 2;     // zo dik blijft de voorkant voor de staart langs
staart_voor_t = 3.2; // en bij de staart achter de tekst

/* [Leds en LDR] */
led_d      = 5;      // 3 of 5 mm
led_h      = 9;      // hoogte van de led, met het kraagje van 1 mm
led_gat    = 3;      // klein gat aan de voorkant, de led zit erachter en steekt niet uit
led_ruim   = 0.6;    // speling rond de led. De ribbels klemmen, zie led_klem
led_klem   = 0.05;   // zoveel drukken de ribbels per kant. Led te strak: lager, te los: hoger
ldr_d      = 5.1;    // een LDR is ovaal: dit is de lange kant
ldr_b      = 4.3;    // de korte kant
ldr_ruim   = 0.4;    // speling rond de LDR
ldr_klem   = 0.1;    // zoveel drukken de ribbels per kant. LDR te strak: lager, te los: hoger

/* [Tekst] */
tekst      = "BRANDWEER STEENBERGEN";   // onder het scherm, "" = geen tekst
tekst_h    = 9;      // hoogte van de letters
tekst_y    = 0.8;    // onderkant van de letters, geteld vanaf de onderkant van de print
tekst_diep = 2;      // diepte van de uitsparing, de losse witte letters zijn 0,15 mm dunner

/* [Schroeven] */
schroef_d  = 3.4;
schroef_kop = 6.6;
dop_d      = 8;      // gat voor een dopje over de schroefkop
dop_diep   = 2.2;    // zo diep ligt de schroefkop onder de voorkant, 0 = gelijk met de voorkant
dop_klem   = 0.1;    // ribbels op het dopje: hoger = strakker

/* [Welk deel] */
deel = "alles";      // [alles, 1, 2, 3, 4, 5, 6, 7, bed1, bed2, bed3, bed4, dopjes, proefstuk, proefstuk1, proefstuk2, letters, proefletters, beeld, controle]

$fn = 48; e = 0.01;
B  = blokken * steek;                         // breedte van alle blokken met hun tussenruimte
yo = print_h - blok_boven - blok_h;           // onderkant blok, geteld vanaf de onderkant van de print
bin = rand_af + rand_dik;
X0 = -eindvak - bin - flens;  X1 = B + eindvak + bin + flens;
Y0 = -bin - flens;            Y1 = print_h + bin + flens;
nd = ceil(blokken / per_deel);
function naad(i) = i <= 0 ? X0 : i >= nd ? X1 : i * per_deel * steek;
verdiep = ruit + ruit_ruim;                   // zo diep ligt de plaat
plaat = ruit ? verdiep + ruit_rand : plaat_dun; // dikte van de voorplaat
z_print = (ruit ? plaat : lip) + blok_diep;                    // hier ligt de groene print
echo(str("Buitenmaat ", X1 - X0, " x ", Y1 - Y0, " mm"));
echo(str("Gat in de plank ", B + 2*eindvak + 2*bin + 1, " x ", print_h + 2*bin + 1, " mm"));

if (ruit) echo(str("Plexiglas ", ruit_l, " x ", ruit_h, " x ", ruit, " mm"));

module opening(van, tot) {                    // verdieping voor de plaat, met een eigen venster per blok erachter
    ym = yo + blok_h/2;
    translate([B/2 - ruit_l/2 - 0.6, ym - ruit_h/2 - 0.4, -e]) cube([ruit_l + 1.2, ruit_h + 0.8, verdiep + e]);
    for (i = [van : tot]) translate([i*steek + (steek - blok_b)/2 + zijrand, yo + overlap, 0])
        cube([blok_b - 2*zijrand, blok_h - 2*overlap, plaat + 1]);
}

module spijlen(a, b, van, tot) {              // ribben tussen de blokken naar achteren, voor de stevigheid
    for (i = [van : tot + 1]) {
        x0 = max(a, i*steek - spijl);  x1 = min(b, i*steek + spijl);
        if (i > 0 && i < blokken) translate([x0, yo - 3, plaat - e]) cube([x1 - x0, blok_h + 6, 5]);
    }
}

module plaatje(a, b) {                        // voorplaat van x = a tot b
    hull() {
        translate([a + (a == X0 ? afschuin : 0), Y0 + afschuin, 0]) cube([b - a - (a == X0 ? afschuin : 0) - (b == X1 ? afschuin : 0), Y1 - Y0 - 2*afschuin, e]);
        translate([a, Y0, afschuin]) cube([b - a, Y1 - Y0, plaat - afschuin]);
    }
}

module venster(i) {
    x = i * steek + (steek - blok_b) / 2;
    hull() {
        translate([x + overlap - 0.8, yo + overlap - 0.8, -e]) cube([blok_b - 2*overlap + 1.6, blok_h - 2*overlap + 1.6, e]);
        translate([x + overlap, yo + overlap, lip]) cube([blok_b - 2*overlap, blok_h - 2*overlap, e]);
    }
    translate([x - speling, yo - speling, lip]) cube([blok_b + 2*speling, blok_h + 2*speling, plaat]);
}

function midden(i) = i*steek + steek/2;       // hart van een blok
function onder(i) = i % 5 == 0 ? i*steek + klik_hoek : midden(i);   // chipkant: eerste lipje naast de aansluiting
module klik(m, sb = steun_b) {   // lipje aan de onderkant met hart m, de aanslagen zitten vast aan de rand. De bovenkant is gespiegeld
    x = m - klik_b/2;
    z = z_print + print_dik + klik_ruim;          // onderkant van de haak
    h = (plaat + z)/2;                            // halverwege: tot hier loopt het lipje taps
    t = z + 1.4 + (klik_haak + klik_ruim)*1.2;    // bovenkant van de haak
    translate([x, 0, 0]) rotate([90, 0, 90]) linear_extrude(klik_b) polygon([
        [-klik_ruim, z], [klik_haak, z + 0.6], [klik_haak, z + 1.4],
        [-klik_ruim, t], [-klik_ruim - klik_dik, t], [-klik_ruim - klik_dik, h],
        [-klik_ruim - klik_voet, plaat - e], [-klik_ruim, plaat - e]]);
    for (sx = [x - 0.8 - sb, x + klik_b + 0.8]) {   // vaste aanslag aan beide kanten
        translate([sx, -rand_af - 0.1, plaat - e]) cube([sb, rand_af + 0.1 + steun_in, z_print - plaat + e]);
        translate([sx, 0, 0]) rotate([90, 0, 90]) linear_extrude(sb) polygon([   // ribbel, even hoog als de haak, schuin aan de bovenkant
            [-rand_af - 0.1, z_print - e], [-ribbel_ruim, z_print - e], [-ribbel_ruim, t - 1], [-ribbel_ruim - 1, t], [-rand_af - 0.1, t]]);
    }
}

staart_y = [-12.5, 8.5, print_h - 2.5, print_h + 12.5];   // hart van de 4 staarten per naad
module staart_vorm(r, kop) {                  // naad op x = 0, de staart steekt naar links. r = speling, kop = extra ruimte aan het eind
    h = (staart_b - staart_hals)/2/staart_l;  k = staart_hals/2 + r*sqrt(1 + h*h);  l = staart_l + kop;
    polygon([[0.01, k], [-l, k + h*l], [-l, -k - h*l], [0.01, -k]]);
}
function staart_v(y) = y == staart_y[1] ? staart_voor_t : staart_voor;
module staart_ribbel(r, v) intersection() {      // klikribbeltje op de schuine kanten
    hull() {
        translate([0, 0, (v + plaat)/2 - 0.45]) linear_extrude(e) staart_vorm(r, 0);
        translate([0, 0, (v + plaat)/2 + 0.05]) linear_extrude(e) staart_vorm(r + staart_klik, 0);
        translate([0, 0, (v + plaat)/2 + 0.55]) linear_extrude(e) staart_vorm(r, 0);
    }
    translate([-staart_l, -20, 0]) cube([staart_l - 1, 40, 9]);
}
module staart(v) {                             // vast aan het deel rechts van de naad, van onderen iets smaller zodat hij er makkelijk in gaat
    hull() {
        translate([0, 0, v + 0.2]) linear_extrude(e) staart_vorm(-0.4, -0.4);
        translate([0, 0, v + 0.7]) linear_extrude(plaat - v - 0.8) staart_vorm(0, 0);
    }
    if (staart_klik) staart_ribbel(0, v);
}
module staart_gat(v) {                         // uitsparing in het deel links van de naad, open aan de achterkant
    translate([0, 0, v]) linear_extrude(9) staart_vorm(staart_ruim, 0.3);
    if (staart_klik) staart_ribbel(staart_ruim, v);
}

led_z = 1;                                    // dikte van het voorkantje bij de led
led_kop = led_d/2 - sqrt(pow(led_d/2, 2) - pow(led_gat/2, 2));   // zo diep zakt de bolle kop in het kleine gat
led_bus = led_z - led_kop + led_h - 1;        // het kraagje rust op de rand van de bus
module led_houder(ruim = led_ruim) {          // led van achter erin, de bolle kop rust op de rand van het kleine gat
    difference() {
        cylinder(d = led_d + ruim + 2.4, h = led_bus);
        translate([0, 0, -e]) cylinder(d = led_gat, h = 9);
        translate([0, 0, -e]) cylinder(d1 = led_gat + 1, d2 = led_gat, h = 0.6);      // wijder naar voren: ook van opzij te zien
        translate([0, 0, led_z]) cylinder(d = led_d + ruim, h = 12);
        translate([0, 0, led_bus - 0.6]) cylinder(d1 = led_d + ruim, d2 = led_d + ruim + 1.2, h = 0.6 + e);
    }
    // 3 ribbels, onderin iets te krap: die drukken zich vast. Bovenin wijder, zodat de led er makkelijk in gaat
    for (a = [30, 150, 270]) rotate(a) translate([led_d/2 + 0.5 - led_klem, 0, led_z + 2]) cylinder(d1 = 1, d2 = 0.5, h = led_bus - led_z - 2.6);
}
module ovaal(ruim) intersection() { circle(d = ldr_d + ruim); square([ldr_d + 9, ldr_b + ruim], center = true); }
module ldr_houder(ruim = ldr_ruim) {          // ovaal gat met een kleinere opening aan de voorkant, 4 ribbels klemmen de LDR
    difference() {
        cylinder(d = ldr_d + ruim + 2.4, h = 4);
        translate([0, 0, 1]) linear_extrude(9) ovaal(ruim);
        translate([0, 0, 3.4 - e]) hull() { linear_extrude(e) ovaal(ruim); translate([0, 0, 0.6 + e]) linear_extrude(e) offset(0.5) ovaal(ruim); }
        translate([0, 0, -e]) hull() { linear_extrude(e) ovaal(0); translate([0, 0, 1]) linear_extrude(2*e) offset(-0.4) ovaal(0); }
    }
    for (x = [-1.2, 1.2], y = [-1, 1]) translate([x, y*(ldr_b/2 + 0.5 - ldr_klem), 1 - e]) cylinder(d1 = 1, d2 = 0.5, h = 2.4);
}
led_x = [-17.5, -6.5];  led_y = [5, 5];         // leds en LDR in de onderhoeken, naast de ledprint
ldr_p = [B + 7.5, 5];

module rand(a, b) {
    difference() {
        translate([max(a, X0 + flens), Y0 + flens, plaat - e]) cube([min(b, X1 - flens) - max(a, X0 + flens), Y1 - Y0 - 2*flens, rand_hoog]);
        translate([a == X0 ? X0 + flens + rand_dik : a - 1, Y0 + flens + rand_dik, 0])
            cube([(b == X1 ? X1 - flens - rand_dik : b + 1) - (a == X0 ? X0 + flens + rand_dik : a - 1), Y1 - Y0 - 2*flens - 2*rand_dik, 99]);
    }
}

dd = max(0, min(dop_diep, plaat - 3.5));      // er blijft minstens 3,5 mm over voor de schroef
// schroeven op gelijke afstand: precies gelijk bij 5 blokken, en 69 tot 73 mm uit elkaar bij 20
sp = (5*steek + 2*(eindvak + bin + flens) - flens) / 4;
function schroeven(a, b) = [for (x = concat(
    a == X0 ? [for (k = [0 : 2]) X0 + flens/2 + k*sp] : [], b == X1 ? [X1 - flens/2 - sp, X1 - flens/2] : [],
    a != X0 && b != X1 ? [a + 47.8, a + 47.8 + 1.5*steek] : [])) if (x > a + 5 && x < b - 5) x];
module schroefgat() {
    cylinder(d = schroef_d, h = 9);
    translate([0, 0, dd]) cylinder(d1 = schroef_kop, d2 = schroef_d, h = 1.8);
    if (dd) cylinder(d = dop_d, h = dd + e);
}
module dopje() {                              // gladde kant op het bed = de kant die je ziet
    cylinder(d1 = dop_d - 0.7, d2 = dop_d - 0.3, h = 0.4);
    translate([0, 0, 0.4 - e]) cylinder(d = dop_d - 0.3, h = dop_diep - 0.6);
    for (a = [0 : 60 : 300]) rotate(a) translate([dop_d/2 - 0.4 + dop_klem, 0, 0.6]) cylinder(d1 = 0.5, d2 = 0.8, h = dop_diep - 0.8 - e);
}

naden = [for (i = [1 : 1 : nd - 1]) naad(i)];
tekst_m = B/2 + (len(tekst) > 1 && nd > 1 ? schuif(tekst, tekst_h, B/2, B/2 + dichtst([for (n = naden) n - B/2])) : 0);   // hart van de tekst, zo valt de naad tussen 2 letters
module letters(t, m) if (len(t) > 0) translate([m, tekst_y, -e]) mirror([1, 0, 0]) tekst_gat(t, tekst_h, tekst_diep + e);

module stuk(a, b, van, tot, ldrs) {          // ldrs = plek van de LDR, leeg = geen
    difference() {
        union() { plaatje(a, b); rand(a, b); }
        if (ruit) opening(van, tot); else for (i = [van : tot]) venster(i);
        // bij de LDR is de plaat aan de achterkant dunner
        if (ruit) for (p = ldrs)
            translate([p[0], p[1], plaat_dun]) cylinder(d = 10.5, h = 9);
        for (x = schroeven(a, b), y = [Y0 + flens/2, Y1 - flens/2])
            translate([x, y, -e]) schroefgat();
        letters(tekst, tekst_m);
        if (b != X1) for (y = staart_y) translate([b, y, 0]) staart_gat(staart_v(y));
        for (p = ldrs) translate([p[0], p[1], -e]) cylinder(d = ldr_d + 2, h = 9);
        if (a == X0) for (k = [0, 1]) translate([led_x[k], led_y[k], -e]) cylinder(d = led_d + led_ruim + 1.5, h = 9);
    }
    if (ruit) spijlen(a, b, van, tot);
    if (a != X0) for (y = staart_y) translate([a, y, 0]) staart(staart_v(y));
    for (i = [van : tot]) { klik(onder(i), i % 5 == 0 ? steun_hoek : steun_b); translate([0, print_h, 0]) mirror([0, 1, 0]) klik(midden(i)); }
    for (p = ldrs) translate([p[0], p[1], 0]) ldr_houder();
    if (a == X0) for (k = [0, 1]) translate([led_x[k], led_y[k], 0]) led_houder();
}
module proefstuk(k) {                         // strook zo dik als de voorplaat, met 1 clipje onder, 1 boven en 1 letter. k = 1: met uitsparingen, k = 2: met staarten
    x = k == 1 ? -30 : 0;  b = k == 1 ? 30 : 24;  // de naad ligt op x = 0
    difference() {
        union() {
            translate([x, -rand_af - rand_dik - 1, 0]) cube([b, print_h + 2*(rand_af + rand_dik + 1), plaat]);
            for (y = [-rand_af - rand_dik, print_h + rand_af]) translate([x, y, plaat - e]) cube([b, rand_dik, rand_hoog]);
        }
        letters(k == 1 ? "R" : "B", k == 1 ? -9 : 12);
        if (k == 1) for (y = [staart_y[1], staart_y[2]]) translate([0, y, 0]) staart_gat(staart_v(y));
    }
    if (k == 2) for (y = [staart_y[1], staart_y[2]]) translate([0, y, 0]) staart(staart_v(y));
    translate([x + 12, 0, 0]) { klik(0); translate([0, print_h, 0]) mirror([0, 1, 0]) klik(0); }
}
module deel_n(i) { stuk(naad(i), naad(i + 1), i*per_deel, min(blokken, (i+1)*per_deel) - 1, i == nd - 1 ? [ldr_p] : []); }
// delen en dopjes samen op een bed van 256 x 256 mm (nummers vanaf 0). Bij 5 is er 1 bed, bij 20 zijn het er 4
bedden = blokken == 5 ? [[0, 1]] : [[0, nd - 1], [1, 2], [3, 4], [5]];
module bed(k) {
    d = bedden[k];
    for (q = [0 : len(d) - 1]) translate([-naad(d[q]), -Y0 + q*127, 0]) deel_n(d[q]);
    if (len(d) == 2) for (q = [0 : 9]) translate([naad(d[1] + 1) - naad(d[1]) + 9 + (q % 3)*13, 140 + floor(q/3)*13, 0]) dopje();
}
if (deel == "alles") for (i = [0 : nd-1]) deel_n(i);
// deel 1 = rechts (met de 2 leds), het hoogste nummer = links (met de LDR). Leg ze op volgorde.
else if (len(search(deel[0], "1234567")) > 0) let (i = search(deel[0], "1234567")[0]) translate([-naad(i), 0, 0]) deel_n(i);
else if (search("bed", deel) == [0, 1, 2]) bed(search(deel[3], "1234")[0]);
else if (deel == "dopjes") for (x = [0 : 4], y = [0 : 1]) translate([x*12, y*12, 0]) dopje();
else if (deel == "proefstuk") { proefstuk(1); translate([12, 0, 0]) proefstuk(2); }
else if (deel == "proefstuk1") proefstuk(1);
else if (deel == "proefstuk2") proefstuk(2);
else if (deel == "letters") tekst_bed(tekst, tekst_h, tekst_diep);
else if (deel == "proefletters") tekst_bed("BR", tekst_h, tekst_diep);
else if (deel == "controle") intersection() {   // moet leeg zijn: plaat, blokken, prints, soldeerpunten, leds en LDR raken de voorkant niet
    for (i = [0 : nd-1]) deel_n(i);
    union() {
        translate([B/2 - ruit_l/2, yo + blok_h/2 - ruit_h/2, 0]) cube([ruit_l, ruit_h, ruit]);
        for (i = [0 : blokken-1]) translate([i*steek + (steek - blok_b)/2, yo, plaat + 0.01]) cube([blok_b, blok_h, blok_diep]);
        for (p = [0 : blokken/5 - 1]) translate([p*5*steek + print_x, 0, z_print + 0.02]) cube([print_b, print_h, print_dik]);
        for (p = [0 : blokken/5 - 1]) translate([p*5*steek + print_x, 0, z_print - 1.5]) {
            for (x = [19, 22.8, 26.9, 31.6, 35.4]) translate([x, 4, 0]) cylinder(d = 2.8, h = 5);        // draden naar de ESP
            for (x = [76.3, 122, 171.9, 213.1]) translate([x, 2.6, 0]) cylinder(d = 1.8, h = 5);          // doorverbindingen
            for (y = [9.5, 13, 17]) translate([218.7, y, 0]) cylinder(d = 3.2, h = 5);                    // STR_OUT, CP_OUT, D_OUT
            translate([83, print_h - 7.5, 0]) cube([12, 7.4, 5]);                                         // voeding
        }
        for (k = [0, 1]) translate([led_x[k], led_y[k], led_z - led_kop + 0.02]) {                         // led, zonder de 0,1 mm die klemt
            translate([0, 0, led_d/2]) sphere(d = led_d - 0.12); translate([0, 0, led_d/2]) cylinder(d = led_d - 0.12, h = led_h - led_d/2);
            translate([0, 0, led_h - 1 + 0.5]) cylinder(d = led_d + 0.8, h = 0.5);
        }
        translate([ldr_p[0], ldr_p[1], 1.02]) linear_extrude(2) offset(-0.12) ovaal(0);
    }
}
else if (deel == "beeld") rotate([90, 0, 180]) {   // alleen om te bekijken
    color("#222") for (i = [0 : nd-1]) deel_n(i);
    color("white") letters(tekst, tekst_m);
    for (i = [0 : blokken-1]) translate([i*steek + (steek - blok_b)/2, yo, (ruit ? plaat : lip) + 0.05]) { color("#111") cube([blok_b, blok_h, blok_diep]);
        for (k = [0:4], r = [0:6]) color((k*3 + r*5 + i*7) % 4 == 0 ? "#f33" : "#777") translate([3.8 + k*7.62, 3.8 + r*7.62, -0.1]) cylinder(d = 5, h = 0.2, $fn = 20); }
    color("#1a7a44") for (p = [0 : blokken/5 - 1]) translate([p*5*steek + print_x, 0, z_print]) cube([print_b, print_h, print_dik]);
    if (ruit) color("#ff2020", 0.3) translate([B/2 - ruit_l/2, yo + blok_h/2 - ruit_h/2, 0.05]) cube([ruit_l, ruit_h, ruit]);
}
