hole_diameter = 6;
hole_distance = 15 + 2 * hole_diameter/2;
thickness = 2;

x_offset = 8;
y_offset = 3;

difference() {
    cube([hole_distance + hole_diameter + 2 * x_offset, hole_diameter + 2 * y_offset, thickness]);
    translate([x_offset + hole_diameter / 2, y_offset + hole_diameter / 2, -1]) cylinder(d=hole_diameter, thickness + 2);
    translate([x_offset + hole_diameter / 2 + hole_distance, y_offset + hole_diameter / 2, -1]) cylinder(d=hole_diameter, thickness + 2);
}