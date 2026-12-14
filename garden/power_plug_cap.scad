width = 72;
length = 76;
height = 4;
thickness = 1;

round_corners = 15;

hole_diameter = 4;
hole_x_offset = 10;
hole_y_offset = 20;

$fn=60;

connector_gap_width = 30;

difference() {
    minkowski() {
        cube([width + 2 * thickness - 2 * round_corners, length + 2 * thickness - 2 * round_corners, height + thickness]);
        cylinder(r=round_corners,h=height - thickness);
    }
    translate([thickness, thickness, thickness])
    minkowski() {
        cube([width - 2 * round_corners, length - 2 * round_corners, height + thickness]);
        cylinder(r=round_corners,h=height + thickness);
    }
    
    translate([width - hole_x_offset + thickness - round_corners, hole_y_offset + thickness - round_corners, -1]) cylinder(d=hole_diameter, height + 2 * thickness + round_corners);
    translate([hole_x_offset + thickness - round_corners, length - hole_y_offset + thickness - round_corners, -1])cylinder(d=hole_diameter, height + 2 * thickness + round_corners);
    
    translate([width/2 - connector_gap_width/2 -round_corners, -round_corners - 1, height]) cube([connector_gap_width, thickness + 2, height + 1]);
    translate([width/2 - connector_gap_width/2 -round_corners, -round_corners + length, height]) cube([connector_gap_width, thickness + 2, height + 1]);
}