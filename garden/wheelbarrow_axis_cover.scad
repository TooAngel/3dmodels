inner_diameter = 21;
height = 20;
thickness = 2;

$fn=120;

difference() {
    cylinder(d=inner_diameter + 2 * thickness, height);
    translate([0, 0, -1]) cylinder(d=inner_diameter, height + 2);
}