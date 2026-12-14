gap = 1.2;
height = 5;


difference() {
  cube([2, 2, height]);
  translate([0.4, 0, -1]) cube([gap, 1.6, height + 2]);
}