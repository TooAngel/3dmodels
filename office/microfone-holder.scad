lower_diameter = 28;
higher_diameter = 30;

thickness = 1;
height = 25;

$fn=80;

module screw() {
    rotate([90, 0, 0]) {
        cylinder(5, d=3.2);
        translate([0, 0, 5]) cylinder(2, d1=3.2, d2=5.2);
    }
}

module holder() {
    cylinder(height, d1=lower_diameter + 2 * thickness, d2=higher_diameter + 2 * thickness);
    translate([-5, lower_diameter / 2, 0]) cube([10, 3, height]);
}


difference() {
    holder();
    translate([0, 0, -1]) cylinder(height + 2, d1=lower_diameter, d2=higher_diameter);
    translate([0, higher_diameter / 2 + 6, 5]) screw();
    translate([0, higher_diameter / 2 + 6, 20]) screw();
    translate([-2.5, -lower_diameter / 2 - 2, -1]) cube([5, 5, height + 2]);
}


