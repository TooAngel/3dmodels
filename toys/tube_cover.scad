tube_diameter = 12;
height = 50;

$fn = 80;

difference() {
    cube([40, 20, height]);
    translate([20, 10, 0]) cylinder(d=tube_diameter, height);
}