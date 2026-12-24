// =====================================================================
//  Voorkant voor de grote lichtkrant: ledprints TS-A20666 (226 x 87 mm)
//  - alleen een voorplaat, de rest valt in het gat in de plank
//  - één lange opening, waar van voren een plaat plexiglas van 4 mm in ligt
//  - de ledprints klikken er van achter in (veerlipjes langs de lange kanten)
//  - links de LDR, rechts 2 leds van 3 mm, ook van achter in te klikken
//  Printen: voorkant op het bed, zwart PETG, support alleen vanaf het bed (onder de rand voor het plexiglas).
//  Links en rechts = zoals je ervoor staat. Let op: van voren gezien loopt x van rechts naar links.
// =====================================================================

/* [Lichtkrant] */
blokken    = 20;     // 5 per ledprint
per_deel   = 3;      // blokken per printdeel (3 past op een bed van 180 mm)
proef_blokken = 2;   // blokken in het proefstuk

/* [Ledprint - MEET NA!] */
blok_b     = 38.1;   // breedte van een blok
blok_h     = 53.3;   // hoogte van een blok
steek      = 45.72;  // hart op hart van twee blokken op de print
blok_diep  = 13;     // voorkant van het blok tot de groene print
print_h    = 87;     // hoogte van de groene print
print_dik  = 1.6;    // dikte van de groene print
blok_boven = 15;     // bovenkant print (kant van de 4094-chips) tot bovenkant blok

/* [Plaat plexiglas] */
ruit       = 4;      // dikte van de plaat, 0 = geen plaat maar een los venster per blok 
ruit_l     = 920;    // lengte van de plaat
ruit_h     = 61;     // hoogte van de plaat
ruit_ruim  = 0.2;    // extra diepte voor tape of lijm
ruit_rand  = 1.5;    // dikte van de rand waar de plaat op ligt
spijl      = 2.4;    // smalle verbinding tussen boven en onder, aan elke naad en tussen de blokken

/* [Voorplaat] */
plaat_dun  = 3;      // dikte zonder plexiglas, en bij de leds en de LDR
lip        = 1.2;    // rand voor het blok langs
overlap    = 0.8;    // zo ver valt die rand over het blok
speling    = 0.4;    // ruimte rond een blok, per kant
flens      = 12;     // rand die op de plank ligt
eindvak    = 18;     // extra stuk links (LDR) en rechts (leds)
afschuin   = 1;

/* [Klik van de ledprint] */
klik_b     = 8;
klik_dik   = 1.4;
klik_haak  = 1.0;
klik_ruim  = 0.3;    // speling langs en achter de print

/* [Opstaande rand in het gat] */
rand_af    = 5;      // afstand tot de print, ruimte voor de lipjes
rand_dik   = 2;
rand_hoog  = 10;

/* [Leds en LDR] */
led_d      = 3;      // 3 of 5 mm
ldr_d      = 5.1;

/* [Schroeven] */
schroef_d  = 3.4;
schroef_kop = 6.6;

/* [Welk deel] */
deel = "alles";      // [alles, links, midden, rechts, proefstuk, beeld, controle]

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

module opening(a, b) {                        // verdieping voor de plaat en de lange opening erachter
    ym = yo + blok_h/2;
    translate([B/2 - ruit_l/2 - 0.6, ym - ruit_h/2 - 0.4, -e]) cube([ruit_l + 1.2, ruit_h + 0.8, verdiep + e]);
    x0 = a == X0 ? 0 : a + spijl;  x1 = b == X1 ? B : b - spijl;
    translate([x0, yo + overlap, 0]) cube([x1 - x0, blok_h - 2*overlap, plaat + 1]);
}

module spijlen(a, b) {                        // steken tussen de blokken naar achteren, voor de stevigheid
    for (x = [if (a != X0) a, if (b != X1) b - spijl]) translate([x, yo - 3, verdiep]) cube([spijl, blok_h + 6, ruit_rand + 5]);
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

module klik(i) {                              // lipje aan de onderkant, de bovenkant is gespiegeld
    x = i * steek + steek/2 - klik_b/2;
    z = z_print + print_dik + klik_ruim;
    translate([x, 0, 0]) rotate([90, 0, 90]) linear_extrude(klik_b) polygon([
        [-klik_ruim, plaat - e], [-klik_ruim, z], [klik_haak, z], [klik_haak, z + 0.5],
        [-klik_ruim, z + 0.5 + (klik_haak + klik_ruim)*1.4], [-klik_ruim - klik_dik, z + 0.5 + (klik_haak + klik_ruim)*1.4],
        [-klik_ruim - klik_dik, plaat + 1.2], [-klik_ruim - klik_dik - 1.2, plaat - e]]);
}

module houder(x, y, d, lengte, haak) {        // bus met 4 veerlipjes, houdt een led of LDR vast
    translate([x, y, 0]) difference() {
        cylinder(d = d + 2.4, h = plaat_dun + lengte + 1.2);
        translate([0, 0, -e]) cylinder(d = d, h = plaat_dun + lengte);
        translate([0, 0, plaat_dun + lengte - e]) cylinder(d1 = d - haak, d2 = d + 0.6, h = 1.2 + 2*e);
        for (a = [0, 90]) rotate(a) translate([-0.6, -d, plaat_dun + 0.4]) cube([1.2, 2*d, lengte + 5]);
    }
}
led_k = led_d + 0.95;                         // kraagje onderaan de led
spot = ruit ? eindvak/2 + 2 : eindvak/2;       // hart van de leds en LDR vanaf de blokken
led_x = [-spot, -spot];  led_y = [print_h/2 - 8, print_h/2 + 8];
ldr_p = [B + spot, print_h/2];

module rand(a, b) {
    difference() {
        translate([max(a, X0 + flens), Y0 + flens, plaat - e]) cube([min(b, X1 - flens) - max(a, X0 + flens), Y1 - Y0 - 2*flens, rand_hoog]);
        translate([a == X0 ? X0 + flens + rand_dik : a - 1, Y0 + flens + rand_dik, 0])
            cube([(b == X1 ? X1 - flens - rand_dik : b + 1) - (a == X0 ? X0 + flens + rand_dik : a - 1), Y1 - Y0 - 2*flens - 2*rand_dik, 99]);
    }
}

module stuk(a, b, van, tot, ldrs) {          // ldrs = plek van de LDR, leeg = geen
    difference() {
        union() { plaatje(a, b); rand(a, b); }
        if (ruit) opening(a, b); else for (i = [van : tot]) venster(i);
        // bij de leds en de LDR is de plaat aan de achterkant dunner
        if (ruit) for (p = concat(a == X0 ? [[led_x[0], led_y[0]], [led_x[1], led_y[1]]] : [], ldrs))
            translate([p[0], p[1], plaat_dun]) cylinder(d = 10.5, h = 9);
        for (x = [a + (a == X0 ? flens/2 : 14), b - (b == X1 ? flens/2 : 14)], y = [Y0 + flens/2, Y1 - flens/2])
            translate([x, y, -e]) { cylinder(d = schroef_d, h = 9); cylinder(d1 = schroef_kop, d2 = schroef_d, h = 1.8); }
        for (p = ldrs) translate([p[0], p[1], -e]) cylinder(d = ldr_d + 2, h = 9);
        if (a == X0) for (k = [0, 1]) translate([led_x[k], led_y[k], -e]) cylinder(d = led_k + 2, h = 9);
    }
    if (ruit) spijlen(a, b);
    for (i = [van : tot]) { klik(i); translate([0, print_h, 0]) mirror([0, 1, 0]) klik(i); }
    for (p = ldrs) {                          // LDR: kleine opening, daarachter de LDR
        houder(p[0], p[1], ldr_d + 0.3, 0.6, 0.7);
        translate([p[0], p[1], 0]) difference() { cylinder(d = ldr_d + 0.4, h = 1); translate([0, 0, -e]) cylinder(d1 = ldr_d, d2 = ldr_d - 0.7, h = 2); }
    }
    if (a == X0) for (k = [0, 1]) {           // led steekt uit, de kraag stopt tegen de plaat
        houder(led_x[k], led_y[k], led_k, 1.3, 0.6);
        translate([led_x[k], led_y[k], 0]) difference() { cylinder(d = led_k + 0.1, h = plaat_dun); translate([0, 0, -e]) cylinder(d = led_d + 0.2, h = 9); }
    }
}
module deel_n(i) { stuk(naad(i), naad(i + 1), i*per_deel, min(blokken, (i+1)*per_deel) - 1, i == nd - 1 ? [ldr_p] : []); }
module proef() {                              // uiteinde met een paar blokken, de 2 leds en ook de LDR, om alles te passen
    stuk(X0, proef_blokken * steek, 0, proef_blokken - 1, [[-spot, print_h/2 + 24]]);
}
if (deel == "alles") for (i = [0 : nd-1]) deel_n(i);
else if (deel == "rechts") translate([-X0, 0, 0]) deel_n(0);
else if (deel == "midden") translate([-naad(1), 0, 0]) deel_n(1);
else if (deel == "links") translate([-naad(nd-1), 0, 0]) deel_n(nd - 1);
else if (deel == "proefstuk") translate([-X0, 0, 0]) proef();
else if (deel == "controle") intersection() {   // moet leeg zijn: plaat, blokken en prints raken de voorkant niet
    for (i = [0 : nd-1]) deel_n(i);
    union() {
        translate([B/2 - ruit_l/2, yo + blok_h/2 - ruit_h/2, 0]) cube([ruit_l, ruit_h, ruit]);
        for (i = [0 : blokken-1]) translate([i*steek + (steek - blok_b)/2, yo, plaat + 0.01]) cube([blok_b, blok_h, blok_diep]);
        for (p = [0 : blokken/5 - 1]) translate([p*5*steek + 1.3, 0, z_print + 0.02]) cube([226, print_h, print_dik]);
    }
}
else if (deel == "beeld") rotate([90, 0, 180]) {   // alleen om te bekijken
    color("#222") for (i = [0 : nd-1]) deel_n(i);
    for (i = [0 : blokken-1]) translate([i*steek + (steek - blok_b)/2, yo, (ruit ? plaat : lip) + 0.05]) { color("#111") cube([blok_b, blok_h, blok_diep]);
        for (k = [0:4], r = [0:6]) color((k*3 + r*5 + i*7) % 4 == 0 ? "#f33" : "#777") translate([3.8 + k*7.62, 3.8 + r*7.62, -0.1]) cylinder(d = 5, h = 0.2, $fn = 20); }
    color("#1a7a44") for (p = [0 : blokken/5 - 1]) translate([p*5*steek + 1.3, 0, z_print]) cube([226, print_h, print_dik]);
    if (ruit) color("#ff2020", 0.3) translate([B/2 - ruit_l/2, yo + blok_h/2 - ruit_h/2, 0.05]) cube([ruit_l, ruit_h, ruit]);
}
