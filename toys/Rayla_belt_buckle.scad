outter_circle_outter = 90;
outter_circle_inner = 70;

middle_circle_outter = 47;
middle_circle_inner = 33;

inner_circle = 25;

height = 3;

minkowski_diameter = 2;

$fn=50;

module buckle() {
    difference() {
        cylinder(d=outter_circle_outter - minkowski_diameter / 2, height - minkowski_diameter / 2);
        translate([0, 0, -1]) cylinder(d=outter_circle_inner + minkowski_diameter / 2, height + 2);
    }

    translate([0, 18, 0]) difference() {
        cylinder(d=middle_circle_outter - minkowski_diameter / 2, height - minkowski_diameter / 2);
        translate([0, 0, -1]) cylinder(d=middle_circle_inner + minkowski_diameter / 2, height + 2);
    }

    translate([-3, 10, 0]) cylinder(d=inner_circle - minkowski_diameter / 2, height - minkowski_diameter / 2);
}

minkowski() {
    buckle();
    sphere(d=minkowski_diameter);
}