arrow_diameter = 7.5;
thickness = 1;
height = 25;
middle = height / 2 + 5;

gap = 3;

$fn=100;

difference() {
    cylinder(d=arrow_diameter + thickness, height);
    translate([0, 0, -1]) cylinder(d=arrow_diameter, middle);
    translate([-(arrow_diameter + 2)/2, -gap/2, middle]) cube([arrow_diameter + 2, gap, height / 2 + 1]);
}