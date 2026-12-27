// =====================================================================
//  Losse letters: apart printen in wit en van voren in de uitsparing drukken, net als de dopjes.
//  Wordt gebruikt door voorkant.scad en behuizing.scad. Alleen hoofdletters, cijfers en spaties.
//  De gaatjes in A, B, D, O, P en R zitten alleen in de witte letter. In het zwart zou daar een los eilandje op het bed komen.
// =====================================================================
letter_font = "Liberation Sans:style=Bold";
letter_smal = 0.82;   // breedte van de letters, 1 = gewoon
letter_tus  = 1.15;   // afstand tussen de letters, 1 = gewoon
letter_ruim = 0.15;   // speling rondom de letter, net als bij de dopjes
letter_klem = 0;      // speling bij het klemrandje. Letter te los: lager (-0.05), te strak: hoger (0.05)

le = 0.01;
abc = "ABCDEFGHIJKLMNOPQRSTUVWXYZ 0123456789";
abc_b = [722, 722, 722, 722, 667, 611, 778, 722, 278, 556, 722, 611, 833, 722, 778, 667, 778, 722, 667, 611, 722, 667, 944, 667, 667, 611, 278,
         556, 556, 556, 556, 556, 556, 556, 556, 556, 556];
function em(s) = s*100/72;                    // echte lettermaat bij text(size = s)
function breed(c, s) = abc_b[search(c, abc)[0]]/1000*em(s)*letter_smal*letter_tus;
function tot(t, s, n) = n <= 0 ? 0 : tot(t, s, n - 1) + breed(t[n - 1], s);    // breedte van de eerste n letters
function dichtst(l, i = 0, b = 1e9) = i == len(l) ? b : dichtst(l, i + 1, abs(l[i]) < abs(b) ? l[i] : b);
// schuift de tekst zo dat naad x tussen 2 letters valt (tekst in spiegelbeeld met hart m)
function schuif(t, s, m, x) = dichtst([for (n = [1 : len(t) - 1]) x - (m + tot(t, s, len(t))/2 - tot(t, s, n))]);

module letter(c, s) scale([letter_smal, 1]) translate([-abc_b[search(c, abc)[0]]/2000*em(s), 0]) text(c, size = s, font = letter_font);   // hart op x = 0
function vul(c) = c == "A" ? [[0.25, 1.1]] : c == "B" || c == "8" ? [[-0.1, 0.52], [0.52, 1.1]] : c == "R" ? [[0.42, 1.1]] : c == "P" ? [[0.36, 1.1]]
    : c == "D" || c == "O" || c == "Q" || c == "0" ? [[-0.1, 1.1]] : c == "4" ? [[0.2, 1.1]] : c == "6" ? [[-0.1, 0.62]] : c == "9" ? [[0.38, 1.1]] : [];
module letter_dicht(c, s) {                   // de letter zonder gaatjes
    k = 0.688*em(s);
    letter(c, s);
    for (v = vul(c)) hull() intersection() { letter(c, s); translate([-s, v[0]*k]) square([2*s, (v[1] - v[0])*k]); }
}
module letter_los(c, s, d) {                  // d = diepte van de uitsparing. De kant die je ziet ligt op het bed, dus in spiegelbeeld
    mirror([1, 0, 0]) difference() {
        union() {
            linear_extrude(0.3) offset(delta = -letter_ruim - 0.05) letter_dicht(c, s);
            translate([0, 0, 0.3 - le]) linear_extrude(d - 0.45 + le) offset(delta = -letter_ruim) letter_dicht(c, s);
            translate([0, 0, 0.8]) linear_extrude(0.4) offset(r = 0.3) offset(delta = -0.3 - letter_klem) letter_dicht(c, s);   // klemrandje
        }
        translate([0, 0, -1]) linear_extrude(9) offset(delta = 0.1) offset(delta = -0.1) difference() { letter_dicht(c, s); letter(c, s); }
    }
}
module tekst_plek(t, s) for (n = [0 : 1 : len(t) - 1]) if (t[n] != " ") translate([tot(t, s, n) + breed(t[n], s)/2 - tot(t, s, len(t))/2, 0, 0]) { $c = t[n]; children(); }
module tekst_gat(t, s, d) tekst_plek(t, s) linear_extrude(d) letter_dicht($c, s);     // uitsparing, leesbaar van boven, hart op x = 0
module tekst_bed(t, s, d, rij = 7) {          // alle letters los op het bed, op volgorde
    u = [for (c = t) if (c != " ") c];
    for (n = [0 : 1 : len(u) - 1]) translate([(n % rij)*14, -floor(n/rij)*14, 0]) letter_los(u[n], s, d);
}
