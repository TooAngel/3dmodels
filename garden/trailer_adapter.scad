wheel_diameter = 8.5;

holder_diameter = 15;

$fn=90;

module back() {
    difference() {
        cylinder(d=holder_diameter, 40);
        translate([0, 7.5, 25])rotate([90, 0, 0]) cylinder(d=5, 17);
    }
}


difference() {
    cube([25, 15, 3]);
    translate([6, 7.5, -1]) cylinder(d=wheel_diameter, 5);
}

difference() {
    translate([17, 7.5, -2]) rotate([0, 45, 0]) back();
    translate([10, 0, -20]) cube([20, 20, 20]);
}
