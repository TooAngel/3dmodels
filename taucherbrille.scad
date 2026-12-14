width = 43;
length = 30;
height = 5;

small_hole_width = 3;
small_hole_length = 24;
small_hole_height = 5;
small_hole_x_offset = 5;
small_hole_y_offset = (length - small_hole_length) / 2;

big_hole_width = 4;
big_hole_length = 24;
big_hole_height = 5;
big_hole_x_offset = 13;
big_hole_y_offset = (length - small_hole_length) / 2;

$fn=90;

difference() {
    translate([0, 0, 1]) minkowski() {
        cube([width-2, length, height-2]);
        sphere(r=1);
    }
    translate([small_hole_x_offset, small_hole_y_offset, -1]) cube([small_hole_width, small_hole_length, small_hole_height + 2]);
    translate([width - small_hole_x_offset - small_hole_width, small_hole_y_offset, -1]) cube([small_hole_width, small_hole_length, small_hole_height + 2]);
    
    translate([big_hole_x_offset, big_hole_y_offset, -1]) cube([big_hole_width, big_hole_length, big_hole_height + 2]);
    translate([width - big_hole_x_offset - big_hole_width, big_hole_y_offset, -1]) cube([big_hole_width, big_hole_length, big_hole_height + 2]);
}
