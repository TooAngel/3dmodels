// Wheel center cap (car rim)
// Printed visible side down, no supports needed.

cap_diameter = 64;     // visible disc
cap_height = 4;
collar_diameter = 58;  // part that sits inside the rim
collar_height = 6;
collar_wall = 3;       // set to collar_diameter / 2 for a solid collar

$fn = 200;

cylinder(d = cap_diameter, h = cap_height);

translate([0, 0, cap_height])
  difference() {
    cylinder(d = collar_diameter, h = collar_height);
    translate([0, 0, -1])
      cylinder(d = collar_diameter - 2 * collar_wall, h = collar_height + 2);
  }
