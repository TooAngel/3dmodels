axis_diameter = 10;
axis_height = 10;

axis_hole_width = 4;
axis_hole_length = 6;

spool_diameter = 70;
spool_diameter_border = 15;
spool_height = 15; //24;
thickness = 2;

screw_diameter = 4;
screw_hole_offset = 14;

/*
difference() {
    cylinder(d=axis_diameter, h=axis_height);
    translate([-axis_hole_width / 2, -axis_hole_length / 2, -1]) cube([axis_hole_width, axis_hole_length, axis_height + 2]);
}
*/

module cutOut() {
    difference() {
        cylinder(d=spool_diameter + spool_diameter_border, h=spool_height - 2 * thickness);
        translate([0, 0, -1]) cylinder(d=spool_diameter, h=spool_height + 2 - 2 * thickness);
    }
    
}


difference() {
    cylinder(d=spool_diameter + spool_diameter_border, h=spool_height);
    translate([0, 0, thickness]) cutOut();
    translate([screw_hole_offset, screw_hole_offset, -1]) cylinder(d=screw_diameter, h=spool_height + 2);
    translate([-screw_hole_offset, screw_hole_offset, -1]) cylinder(d=screw_diameter, h=spool_height + 2);
    translate([-screw_hole_offset, -screw_hole_offset, -1]) cylinder(d=screw_diameter, h=spool_height + 2);
    translate([screw_hole_offset, -screw_hole_offset, -1]) cylinder(d=screw_diameter, h=spool_height + 2);
    
    translate([spool_diameter / 2, 0, 0]) cube([10, 1, 10]);
}
