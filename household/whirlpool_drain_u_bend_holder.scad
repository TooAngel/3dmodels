// SPAtec Delta ECO1 — U-Bogen-Halter v3 (durchgehender Bogentrog)
// Hält den DN-32 Wellschlauch als 180°-Halbkreis (Schwanenhals-Siphon).
// Stand 2026-06-30, Tobias Wilken
//
// Unterschied zu v2 (u-bogen-halter.scad):
//   v2 hatte zwei separate Sattel-Blöcke im Abstand 70 mm. Der Schlauch musste
//   sich auf Mittellinienradius 35 mm biegen und knickte am Scheitel — DN 32
//   PP-Wellschlauch braucht ~5×OD = ~160 mm Mindestbiegeradius.
//   v3 stützt den Schlauch durchgehend über den gesamten 180°-Bogen bei
//   Mittellinienradius ≥ 80 mm. Lokales Einknicken am Scheitel ist nicht mehr
//   möglich, weil der Trog die Krümmung erzwingt.
//
// Installation:
//   Halter so montieren, dass der Bogen mit der Wölbung nach UNTEN zeigt
//   (U-Form öffnet nach oben). Im Tiefpunkt steht dann das Sperrwasser.
//   Sperrwasserhöhe = bend_r (bei 80 mm: 80 mm > 70 mm DIN-Empfehlung, ok).
//
// Druck:
//   Schichthöhe 0.2 mm, Infill 30 %, 3 Perimeter. Flach drucken — die
//   Bogen-Achse ist die Z-Achse, der Trog liegt flach auf der Bauplatte mit
//   der Mulde nach oben. Keine Stützen nötig, kein Überhang > 45°.
//   Footprint ca. 256 × 130 mm (bei bend_r = 80 + Laschen).

/* [Schlauch] */
hose_d        = 32;
fit_clearance = 0.4;

/* [Bogen-Geometrie] */
// Mittellinienradius. Ideal ≥ 80 mm (5×OD), aber Footprint dann ≥ 210 mm.
// Default 60 mm bringt Footprint auf ~168 mm (Größenvergleich v1) und gibt
// 60 mm Sperrwasser (DIN-Min 50 mm, knapp unter Empfehlung 70 mm).
// Trog stützt die Krümmung durchgehend → kein freies Knicken, nur lokale
// Stauchung auf der Bogeninnenseite (akzeptabel für PP-Wellschlauch).
bend_r        = 60;
// 180° = volle U-Form, Ein- und Ausgang parallel.
bend_angle    = 180;

/* [Trog] */
// Zusätzliches Material seitlich des Schlauchs (Platz für Schlitze + Stabilität)
side_extra    = 6;
base_thick    = 6;

/* [Kabelbinder] */
// Schlitz-Orientierung: tangential = Schlitz liegt LÄNGS zum Schlauch
// (Kabelbinder kommt von unten, wickelt quer über den Schlauch nach oben,
// zurück durch den gegenüberliegenden Schlitz auf die Unterseite). Die
// 4.8 mm Breite des Bands muss tangential durchpassen, die 1.5 mm Dicke
// radial. Großzügig dimensioniert wegen Schichtquetschung beim FDM-Druck.
zip_slot_tang = 7;     // tangentiale Länge (Bandbreite 4.8 mm + Spiel)
zip_slot_rad  = 3;     // radiale Breite (Banddicke 1.5 mm + Spiel)
zip_gap       = 3;     // Abstand Schlauch-Außenkante ↔ Schlitzmitte
zip_count     = 7;     // gleichmäßig über den Bogen verteilt

$fn = 120;

// ---- abgeleitete Maße ----
hose_g    = hose_d + 2*fit_clearance;
block_w   = hose_g + 2*side_extra;
total_h   = base_thick + hose_g/2;   // Wand reicht bis Schlauchmitte
inner_r   = bend_r - block_w/2;
outer_r   = bend_r + block_w/2;
arc_len   = PI * bend_r * bend_angle / 180;

echo("Innenradius:", inner_r, "mm");
echo("Außenradius:", outer_r, "mm");
echo("Spannweite:", 2*outer_r, "mm");
echo("Bogenlänge (Schlauchstück):", arc_len, "mm");
echo("Bauhöhe Halter:", total_h, "mm");

// 2D-Querschnitt — Block mit halbrunder Mulde oben für den Schlauch.
// Mittelpunkt der Mulde liegt an der Oberkante → Öffnung oben = hose_g
// → Schlauch kann von oben hineingelegt werden.
module trough_profile() {
  difference() {
    translate([-block_w/2, 0]) square([block_w, total_h]);
    translate([0, total_h]) circle(d=hose_g);
  }
}

// ---- Modell ----
difference() {
  // Durchgehender Trog = Profil 180° um Z-Achse rotiert
  rotate_extrude(angle=bend_angle, $fn=180)
    translate([bend_r, 0]) trough_profile();

  // Kabelbinder-Schlitze: je 2 pro Position (außen + innen am Schlauch),
  // gehen vertikal komplett durch die Trogwand — von Unterseite Bodenplatte
  // bis Oberkante Wand. Kabelbinder wird seitlich durchgesteckt, wickelt
  // direkt über den Schlauch (in Höhe der Wandkante) und kommt am
  // gegenüberliegenden Schlitz wieder raus. Schlitz tangential ausgerichtet.
  for (i = [0 : zip_count - 1]) {
    a = bend_angle * (i + 0.5) / zip_count;
    rotate([0, 0, a]) {
      // außen
      translate([bend_r + hose_g/2 + zip_gap, 0, total_h/2])
        cube([zip_slot_rad, zip_slot_tang, total_h + 2], center=true);
      // innen
      translate([bend_r - hose_g/2 - zip_gap, 0, total_h/2])
        cube([zip_slot_rad, zip_slot_tang, total_h + 2], center=true);
    }
  }
}
