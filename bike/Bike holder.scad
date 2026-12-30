diameter = 27;
height = 30;

thickness = 5;

cylinder(d=diameter-1, height);

$fn = 40;

translate([0, thickness/2, 40]) rotate([90, 0, 0]) {
    minkowski() {
        difference() {
        cylinder(d=diameter, thickness);
        translate([0, 0, -1]) cylinder(d=diameter-2, thickness + 2);
        };
        sphere(2);
    }
}
