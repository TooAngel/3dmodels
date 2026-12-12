// Dirt guard for the defrost-water drain of a Bosch KIR81AFE0 fridge.
// A short tube sits loosely in the drain hole (~9-10 mm). A wide cap on four
// legs stands on the channel floor over the hole: water flows in at floor
// level between the legs, crumbs larger than the gap stay outside, and the
// cap cannot fall into the hole. Below the tube a springy diamond (like the
// original Bosch part 00617875) reaches into the drain hose and scrapes it
// when the part is pulled out and pushed back in.
// Printed cap-down, no supports.
//
// v2 (12-12): tube thinner (v1 9 mm was too big), cap 14 -> 24 mm, diamond as wide as the tube,
// straight stick replaced by the diamond.

hole_d    = 9;     // drain hole diameter (measured ~9-10 mm)
clearance = 1.5;   // tube is this much smaller than the hole
stem_len  = 6;     // how deep the tube goes into the hole
wall      = 1.2;   // tube wall
gap       = 2;     // height of the water inlets (crumbs > gap stay out)
cap_d     = 24;    // cap diameter; the channel is much wider
cap_h     = 2.8;
legs      = 4;
leg_w     = 2;     // tangential width of each leg

diamond_w   = hole_d - clearance; // as wide as the tube (PLA is too stiff to spring)
diamond_h   = 20;  // length of the diamond
strand_t    = 1.0; // strand thickness in the diamond plane (thin = springy)
strand_d    = 1.6; // strand depth (perpendicular to the diamond plane)
tail_len    = 10;  // straight tail below the diamond
tail_d      = 2.4;
ball_d      = 3.6; // ball at the tail end, guides it into the hose

stem_od = hole_d - clearance;
stem_id = stem_od - 2 * wall;
bar_w   = strand_d + 1;

$fn = 80;

module legs() {
  for (i = [0 : legs - 1])
    rotate([0, 0, i * 360 / legs + 45])
      translate([stem_id / 2, -leg_w / 2, 0])
        cube([cap_d / 2 - stem_id / 2 - 0.5, leg_w, gap]);
}

// straight strand from p1 to p2 in the XZ plane, depth strand_d in Y
module strand(p1, p2) {
  hull() {
    translate([p1[0], 0, p1[1]]) cube([strand_t, strand_d, 0.01], center = true);
    translate([p2[0], 0, p2[1]]) cube([strand_t, strand_d, 0.01], center = true);
  }
}

module diamond() {
  w = diamond_w / 2 - strand_t / 2;
  h = diamond_h;
  // solid foot so the diamond does not hinge on a single point at the bar
  translate([-1.5, -strand_d / 2, 0]) cube([3, strand_d, 2]);
  strand([0, 0], [ w, h / 2]);
  strand([0, 0], [-w, h / 2]);
  strand([ w, h / 2], [0, h]);
  strand([-w, h / 2], [0, h]);
  // short vertical pads at the widest points so they rub flat on the hose
  for (s = [-1, 1])
    translate([s * w - strand_t / 2, -strand_d / 2, h / 2 - 1.5])
      cube([strand_t, strand_d, 3]);
}

// Modelled in print orientation: cap on the bed, everything else pointing up.
union() {
  // cap with a slight chamfer so it does not catch dirt at the edge
  cylinder(d1 = cap_d - 1, d2 = cap_d, h = cap_h);
  // legs between cap and tube; their outer ends stand on the channel floor
  translate([0, 0, cap_h]) legs();
  // tube into the drain hole, slightly tapered tip for easy insertion
  translate([0, 0, cap_h + gap])
    difference() {
      union() {
        cylinder(d = stem_od, h = stem_len - 1);
        translate([0, 0, stem_len - 1])
          cylinder(d1 = stem_od, d2 = stem_od - 0.8, h = 1);
      }
      translate([0, 0, -1]) cylinder(d = stem_id, h = stem_len + 2);
    }
  // cross bar at the tube tip, then diamond, tail and ball
  translate([0, 0, cap_h + gap + stem_len]) {
    translate([-stem_od / 2 + 0.5, -bar_w / 2, -1.2]) cube([stem_od - 1, bar_w, 1.2]);
    diamond();
    translate([0, 0, diamond_h - 0.5]) cylinder(d = tail_d, h = tail_len + 0.5);
    translate([0, 0, diamond_h + tail_len]) sphere(d = ball_d);
  }
}
