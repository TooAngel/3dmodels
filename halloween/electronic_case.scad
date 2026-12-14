width = 100;
length = 120;
height = 60;
thickness = 2;

elevation = 10;

hole_distance = 37;
hole_offset_x = width / 2 - hole_distance / 2;
hole_offset_y = length / 2 / 2 - hole_distance / 2 + length / 2;

$fn = 80;

difference() {
    cube([width + 2 * thickness , length + 2 * thickness, height + thickness]);
    translate([thickness, thickness, thickness + elevation]) cube([width, length, height]);
    translate([thickness, thickness, thickness]) cube([width, length / 2, height]);
    translate([thickness, 2 * thickness + length / 2, 0]) cube([width, length / 2 - thickness, elevation]);
    // power hole
    translate([10, -thickness, 10]) rotate([-90, 0, 0]) cylinder(d=15, h=3*thickness);
    
    // data hole
    translate([width, 1/4 * length, 15]) rotate([0, 90, 0]) cylinder(d=20, h=3*thickness);
    
    
    // screw holes
    translate([hole_offset_x, hole_offset_y, elevation]) cylinder(d=3, h=3*thickness);
    translate([hole_offset_x + hole_distance, hole_offset_y, elevation]) cylinder(d=3, h=3*thickness);
    translate([hole_offset_x, hole_offset_y + hole_distance, elevation]) cylinder(d=3, h=3*thickness);
    translate([hole_offset_x + hole_distance, hole_offset_y + hole_distance, elevation]) cylinder(d=3, h=3*thickness);
    
    // motor cable holes
    translate([-thickness, 3/4 * length, elevation + 10]) rotate([0, 90, 0]) cylinder(d=10, h=3*thickness);
    translate([width, 3/4 * length, elevation + 10]) rotate([0, 90, 0]) cylinder(d=10, h=3*thickness);
}

difference() {
    translate([0, -20, 0]) cube([width + 2 * thickness , length + 2 * thickness + 40, thickness]);
    
    translate([1/4 * (width + 2 * thickness), -10, -thickness]) cylinder(d=4, 3 * thickness);
    translate([3/4 * (width + 2 * thickness), -10, -thickness]) cylinder(d=4, 3 * thickness);
    
    translate([1/4 * (width + 2 * thickness), length + 2 * thickness + 10, -thickness]) cylinder(d=4, 3 * thickness);
    translate([3/4 * (width + 2 * thickness), length + 2 * thickness + 10, -thickness]) cylinder(d=4, 3 * thickness);
}