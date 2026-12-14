// Haargummi-Dose für Kknekki-Gummis (Carla)
// Gummis liegen flach gestapelt, Eingriff-Schlitz vorne + hinten, Name seitlich erhaben.
// Export: part="body" / part="text" (für Farbwechsel) / part="all"

part = "all";

name      = "Carla";
font      = "DejaVu Sans:style=Bold";

tie_d     = 60;    // Außendurchmesser Gummi (Shop-Angabe ~6 cm)
tie_t     = 8;     // Dicke Gummi
count     = 6;     // Mindestanzahl
clear_d   = 4;     // Spiel im Durchmesser
head_room = 8;     // Luft oben

wall      = 2.4;
floor_t   = 2.0;

slot_w    = 22;    // Eingriffbreite
slot_bot  = 8;     // Unterkante Eingriff über Boden-Innenseite

text_size = 12;
text_relief = 1.0;

$fn = 160;

inner_r = (tie_d + clear_d) / 2;
inner_h = count * tie_t + head_room;
outer_r = inner_r + wall;
height  = floor_t + inner_h;

module body() {
  difference() {
    cylinder(r = outer_r, h = height);
    translate([0, 0, floor_t]) cylinder(r = inner_r, h = height);
    // Eingriff vorne/hinten (±Y), U-förmig
    for (s = [1, -1])
      translate([0, s * outer_r, 0])
        rotate([90, 0, 0])
          linear_extrude(height = 4 * wall, center = true)
            hull() {
              translate([0, floor_t + slot_bot + slot_w / 2]) circle(d = slot_w);
              translate([-slot_w / 2, height - 1]) square([slot_w, 10]);
            }
  }
}

// Text um den Zylinder gewickelt: flachen Text in schmale Streifen schneiden,
// jeden Streifen auf seinen Winkel drehen.
module name_text() {
  strip = 0.6;
  span  = text_size * len(name) * 0.8;          // großzügige Breite
  z_mid = floor_t + slot_bot + (inner_h - slot_bot) / 2;
  for (x = [-span / 2 : strip : span / 2])
    rotate([0, 0, x / outer_r * 180 / PI])     // +X ist Mitte
      translate([outer_r - 0.4, 0, z_mid])
        rotate([90, 0, 90])
          linear_extrude(height = text_relief + 0.4)
            translate([-x, 0])
              intersection() {
                translate([x - strip / 2 - 0.01, -50]) square([strip + 0.02, 100]);
                text(name, size = text_size, font = font, halign = "center", valign = "center");
              }
}

if (part == "body") body();
else if (part == "text") name_text();
else { color("white") body(); color("hotpink") name_text(); }
