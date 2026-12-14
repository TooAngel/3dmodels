cabel_diameter = 5;
screw_diameter = 4;
thickness = 1;

$fn=60;

difference() {
    cube([12, 6, 6]);
    translate([1, -1, 1]) cube([5, 8, 8]);
    translate([9, 3, -1]) cylinder(d=screw_diameter, h=8);
}