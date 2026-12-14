height = 40;
width = 45;
length = 60; // maybe 70

thickness = 2;

hole_distance = 15;
hole_diameter = 4;

motor_hole_height = 28;
motor_hole_diameter = 14;

$fn = 100;

difference() {
    cube([width + 2 * thickness, length + 2 * thickness, height + 2 * thickness]);
    translate([thickness, thickness, thickness]) cube([width, length + 2 * thickness, height + 2 * thickness]);
    
    translate([width / 2 + thickness, -thickness, motor_hole_height]) rotate([-90, 0, 0]) cylinder(d = motor_hole_diameter, 2 * thickness);

translate([(width + 2 * thickness) / 2, 0, (height + 2 * thickness) / 2]) rotate([0, 0, 0]) translate([hole_distance, -thickness, 0]) rotate([-90, 0, 0]) cylinder(d = hole_diameter, 2 * thickness);
translate([(width + 2 * thickness) / 2, 0, (height + 2 * thickness) / 2]) rotate([0, 60, 0]) translate([hole_distance, -thickness, 0]) rotate([-90, 0, 0]) cylinder(d = hole_diameter, 2 * thickness);
translate([(width + 2 * thickness) / 2, 0, (height + 2 * thickness) / 2]) rotate([0, 120, 0]) translate([hole_distance, -thickness, 0]) rotate([-90, 0, 0]) cylinder(d = hole_diameter, 2 * thickness);
translate([(width + 2 * thickness) / 2, 0, (height + 2 * thickness) / 2]) rotate([0, 180, 0]) translate([hole_distance, -thickness, 0]) rotate([-90, 0, 0]) cylinder(d = hole_diameter, 2 * thickness);
translate([(width + 2 * thickness) / 2, 0, (height + 2 * thickness) / 2]) rotate([0, 240, 0]) translate([hole_distance, -thickness, 0]) rotate([-90, 0, 0]) cylinder(d = hole_diameter, 2 * thickness);
translate([(width + 2 * thickness) / 2, 0, (height + 2 * thickness) / 2]) rotate([0, 300, 0]) translate([hole_distance, -thickness, 0]) rotate([-90, 0, 0]) cylinder(d = hole_diameter, 2 * thickness);
translate([(width + 2 * thickness) / 2, 0, (height + 2 * thickness) / 2]) rotate([0, 360, 0]) translate([hole_distance, -thickness, 0]) rotate([-90, 0, 0]) cylinder(d = hole_diameter, 2 * thickness);

}

difference() {
translate([-10, 0, 0]) cube([width + 2 * thickness + 20, length + 2 * thickness, thickness]);
    translate([-5, 1/4 * (length + 2 * thickness), -thickness]) cylinder(d=4, 3 * thickness);
    translate([-5, 3/4 * (length + 2 * thickness), -thickness]) cylinder(d=4, 3 * thickness);
    
    translate([width + 2 *thickness +5, 1/4 * (length + 2 * thickness), -thickness]) cylinder(d=4, 3 * thickness);
    translate([width + 2 *thickness +5, 3/4 * (length + 2 * thickness), -thickness]) cylinder(d=4, 3 * thickness);
}
