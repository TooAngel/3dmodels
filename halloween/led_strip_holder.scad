led_width = 11;
led_height= 4;

length = 7;

screw_diameter = 3;
thickness = 2;
screw_width = 7;

$fn = 60;

rotate([90, 0, 0]) difference() {
    cube([led_width + screw_width + 2 * thickness, length, led_height + thickness]);
    translate([thickness, -1, -1]) cube([led_width, length + 2, led_height + 1]);
    translate([2 * thickness + led_width, -1, thickness]) cube([led_width, length + 2, led_height + 1]);
    translate([2 * thickness + led_width + screw_width / 2, length / 2, -1]) cylinder(d=screw_diameter, 2 * thickness);
    
}