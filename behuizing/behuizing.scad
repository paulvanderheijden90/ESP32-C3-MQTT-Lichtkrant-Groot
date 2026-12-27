// =====================================================================
//  Behuizing voor de print van de grote lichtkrant (112 x 72 mm)
//  - onderbak: de print klikt vast op 4 pootjes
//  - deksel: klikt vast met 4 lipjes, los te maken door de vensters in de wand
//  - 4 schroefogen: 2 links en 2 rechts
//  - sleuven bovenin de wand: kabels erin leggen, deksel erop
//  Printen: zwart PETG, zonder support. Bak met de bodem op het bed, deksel op zijn kop.
//  x = van links naar rechts, y = van onder naar boven, zoals de tekst op de print staat.
// =====================================================================

include <../voorkant/letters.scad>

/* [Print] */
print_b   = 112;
print_h   = 72;
print_dik = 1.6;
gat       = 4;      // hart van een schroefgat tot de rand
boven     = 24;     // vrije ruimte boven de print (stekkers en ESP)
onder     = 6;      // ruimte onder de print (soldeer en draadjes)

/* [Bak] */
wand      = 2.4;
bodem     = 2.4;
r_hoek    = 4;
ruim_l    = 1;      // ruimte tussen de print en de wand
ruim_r    = 9;      // kant van het relais
ruim_o    = 14;     // kant van de 5V-strip
ruim_b    = 8;      // kant van de stekkers
oor       = 12;     // ophangoren links en rechts, 0 = geen
oor_gat   = 4.5;
oor_af    = 13;     // hart van een oog tot de binnenhoek: 2 ogen links en 2 rechts

/* [Sleuven: midden, breedte, diepte] */
sl_onder  = [45, 44, 9];    // voeding en ledprints
sl_boven  = [70, 28, 7];    // data, leds, LDR en scherm
sl_rechts = [52, 14, 7];    // relais, naast de schroefklem

/* [Klik] */
lip_b     = 12;     // lipjes van het deksel
lip_dik   = 1.4;
lip_haak  = 0.8;
lip_z     = 8;      // zo diep onder het deksel zit de haak
lip_ruim  = 0.25;
x_onder   = [8, 95];
x_boven   = [25, 100];

/* [Tekst] */
tekst_h    = 9;     // hoogte van de letters
tekst_diep = 1.6;   // diepte van de uitsparing, de losse witte letters zijn 0,15 mm dunner

/* [Welk deel] */
deel = "alles";     // [alles, bak, deksel, letters, open, controle_deksel, controle_print]

$fn = 48; e = 0.01;
xa = -ruim_l;  xb = print_b + ruim_r;
ya = -ruim_o;  yb = print_h + ruim_b;
zp = bodem + onder;                    // onderkant print
H  = zp + print_dik + boven;           // bovenkant wand
echo(str("Schroefgaten ", xb - xa + 2*wand + oor + 1, " x ", yb - ya - 2*oor_af, " mm hart op hart"));
echo(str("Buitenmaat ", xb-xa+2*wand + (oor ? 2*oor+2 : 0), " x ", yb-ya+2*wand, " x ", H + bodem, " mm"));

module blok(m, h, r) {                 // binnenmaat met rand m eromheen, ronde hoeken
    linear_extrude(h) offset(r) offset(-r) translate([xa - m, ya - m]) square([xb - xa + 2*m, yb - ya + 2*m]);
}

module printklem(x) {                  // klemt de rand van de print, onderkant (y = 0)
    z = zp + print_dik + 0.2;
    translate([x - 4, 0, 0]) rotate([90, 0, 90]) linear_extrude(8) polygon([
        [-0.3, bodem - e], [-0.3, z], [0.8, z], [0.8, z + 0.5], [-0.3, z + 2.2], [-1.6, z + 2.2], [-1.6, bodem + 1.2], [-2.8, bodem - e]]);
}

module trekrib(l, h) {                 // ribje om een tie-wrap om de kabel vast te zetten
    difference() {
        translate([-1.5, -e, bodem - e]) cube([3, l, h - bodem]);
        translate([-5, l - 4.5, h - 6.5]) cube([10, 2, 4.5]);
    }
}

module venster(x) { translate([x - lip_b/2 - 0.5, -wand - e, H - lip_z - 3.4]) cube([lip_b + 1, wand + 2*e, 3.4]); }

module bak() {
    difference() {
        union() {
            blok(wand, H, r_hoek);
            if (oor) for (x = [xa - wand - oor/2, xb + wand + oor/2], y = [ya + oor_af, yb - oor_af]) hull() {
                translate([x, y, 0]) cylinder(d = oor + 2, h = 4);
                translate([x < 0 ? xa - wand : xb + wand - 1, y - 11, 0]) cube([1, 22, 4]);
            }
        }
        translate([0, 0, bodem]) blok(0, H, r_hoek - wand + 0.4);
        for (x = x_onder) translate([0, ya, 0]) venster(x);
        for (x = x_boven) translate([0, yb, 0]) mirror([0, 1, 0]) venster(x);
        translate([sl_onder[0] - sl_onder[1]/2, ya - wand - 1, H - sl_onder[2]]) cube([sl_onder[1], wand + 1 + e, 99]);
        translate([sl_boven[0] - sl_boven[1]/2, yb - e, H - sl_boven[2]]) cube([sl_boven[1], wand + 1, 99]);
        translate([xb - e, sl_rechts[0] - sl_rechts[1]/2, H - sl_rechts[2]]) cube([wand + 1, sl_rechts[1], 99]);
        if (oor) for (x = [xa - wand - oor/2 - 0.5, xb + wand + oor/2 + 0.5], y = [ya + oor_af, yb - oor_af]) translate([x, y, -e]) cylinder(d = oor_gat, h = 9);
    }
    // pootjes met pen
    for (x = [gat, print_b - gat], y = [gat, print_h - gat]) translate([x, y, bodem - e]) {
        cylinder(d1 = 8, d2 = 6, h = onder + e);
        cylinder(d = 2.8, h = onder + print_dik + 0.4);
        translate([0, 0, onder + print_dik + 0.4 - e]) cylinder(d1 = 2.8, d2 = 1.8, h = 0.8);
    }
    // steun in het midden, op plekken zonder soldeer
    translate([20, 9.3, bodem - e]) cube([74, 1.4, onder]);
    translate([92, 50, bodem - e]) cylinder(d = 5, h = onder);
    for (x = [25, 87]) printklem(x);
    for (x = [30, 85]) translate([0, print_h, 0]) mirror([0, 1, 0]) printklem(x);
    for (x = [sl_onder[0] - 11, sl_onder[0] + 11]) translate([x, ya, 0]) trekrib(9, H - sl_onder[2] - 1);
    translate([sl_boven[0], yb, 0]) mirror([0, 1, 0]) trekrib(6, H - sl_boven[2] - 1);
    translate([xb, sl_rechts[0] , 0]) rotate(90) trekrib(6.5, H - sl_rechts[2] - 1);
}

module lip(x) {                        // lipje van het deksel, voor de onderwand (y = ya)
    translate([x - lip_b/2, ya, H]) rotate([90, 0, 90]) linear_extrude(lip_b) polygon([
        [lip_ruim, e], [lip_ruim, -lip_z - 0.15], [-lip_haak, -lip_z - 0.15], [-lip_haak, -lip_z - 0.6],
        [lip_ruim, -lip_z - 2.8], [lip_ruim + lip_dik, -lip_z - 2.8], [lip_ruim + lip_dik, -1.2], [lip_ruim + lip_dik + 1.2, e]]);
}

module deksel() {
    difference() {
        translate([0, 0, H]) hull() {
            blok(wand, bodem - 1, r_hoek);
            blok(wand - 1, bodem, r_hoek - 1);
        }
        for (i = [0:7]) translate([62 + i*6, 22, H - 1]) hull() for (y = [0, 30]) translate([0, y, 0]) cylinder(d = 2, h = 9, $fn = 20);
        translate([(xa + xb)/2, 60, H + bodem - tekst_diep]) tekst_gat("LICHTKRANT", tekst_h, 9);
        translate([28, 22, H + bodem - tekst_diep]) tekst_gat("5V", tekst_h, 9);
    }
    for (x = x_onder) lip(x);
    translate([0, ya + yb, 0]) mirror([0, 1, 0]) for (x = x_boven) lip(x);
    // hoekjes houden het deksel op zijn plek
    for (y = [ya + 14, yb - 17]) {
        translate([xa + 0.3, y, H - 3]) cube([1.6, 12, 3 + e]);
        translate([xb - 1.9, y, H - 3]) cube([1.6, 12, 3 + e]);
    }
}

module printje() {                     // alleen om te bekijken en te controleren
    color("#1f7a45") translate([0, 0, zp + 0.05]) difference() {
        cube([print_b, print_h, print_dik]);
        for (x = [gat, print_b - gat], y = [gat, print_h - gat]) translate([x, y, -1]) cylinder(d = 3.2, h = 9);
    }
    z = zp + print_dik + 0.05;
    color("#1f63c4") translate([77, 28.5, z]) cube([19.2, 15.5, 15.7]);          // relais
    color("#2a9d4a") translate([101, 28, z]) cube([10.3, 16, 14]);               // schroefklem
    color("#222") translate([58.5, 23, z]) cylinder(d = 10, h = 16);             // C1
    color("#333") translate([10, 48, z]) cube([24, 22, 16]);                     // ESP op voetjes
    color("#222") translate([36, 66, z]) cube([66, 3, 17]);                      // stekkers
    color("#222") translate([6.4, 18.9, z]) cube([31, 8, 17]);                   // extra pinnen
    color("#222") translate([32.5, 32, z]) cube([18, 8, 9]);                     // U1
    color("#ccc") for (y = [6, 14]) translate([10.5, y - 2.5, z]) cube([91, 5, 1]);
}

if (deel == "alles") { bak(); translate([0, yb - ya + 20, H + bodem]) mirror([0, 0, 1]) deksel(); }
else if (deel == "bak") bak();
else if (deel == "deksel") translate([0, 0, H + bodem]) rotate([180, 0, 0]) deksel();
else if (deel == "letters") tekst_bed("LICHTKRANT5V", tekst_h, tekst_diep, 6);
else if (deel == "open") { color("#3a3f47") bak(); printje(); color("#3a3f47") translate([0, 0, 38]) deksel(); }
else if (deel == "controle_deksel") intersection() { bak(); deksel(); }
else if (deel == "controle_print") intersection() { union() { bak(); deksel(); } printje(); }
