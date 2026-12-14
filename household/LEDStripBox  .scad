width = 80;
length = 120;

height = 87;

thickness = 1;

// breadboard
breadboard_thickness = 2;
breadboard_length = 101;
breadboard_height = 51;
breadboard_cover = breadboard_thickness + 3;

// power hole
power_hole_diameter = 4;
power_hole_offset_x = 9;
power_hole_distance = 99;
power_hole_offset_y = 3;

// elevation
elevation_x_offset = 37;
elevation_height = 10;
elevation_width = 6;
elevation_length = length / 3;

// led holes
led_hole_diameter = 11;
led_hole_z_offset = 25;
led_hole_x_offset = elevation_x_offset + led_hole_diameter;

// vent hole
vent_hole_diameter = 10;

cap_heigth = 10;
microfone_diameter = 14;

$fn=80;

module vent_hole() {
    translate([-thickness - 1, 0, 0]) rotate([0, 90, 0]) cylinder(d=vent_hole_diameter, h=thickness + 2);
}

module box() {
// box
difference() {
    translate([-thickness, -thickness, -thickness]) cube([width + 2 * thickness, length + 2 * thickness, height]);
    cube([width, length, height]);

    // power holes
    translate([power_hole_offset_x, power_hole_offset_y, -thickness-1]) cylinder(d=power_hole_diameter, h=thickness+2);
    translate([power_hole_offset_x, power_hole_offset_y + power_hole_distance, -thickness-1]) cylinder(d=power_hole_diameter, h=thickness+2);

    // LED hole
    translate([led_hole_x_offset, 1, led_hole_z_offset]) rotate([90, 0, 0]) cylinder(d=led_hole_diameter, h=thickness+2);

    // power hole
    translate([led_hole_x_offset, length + thickness + 1, led_hole_z_offset]) rotate([90, 0, 0]) cylinder(d=led_hole_diameter, h=thickness+2);
    
    for ( j = [0: 4]) {
     for ( i = [0 : 7] ) {
        translate([0, 7 + i*15, 10 + j * 15]) vent_hole();
     }
 }
}


    


// divider
translate([elevation_x_offset, (length  - breadboard_length)/ 2, 0]) difference() {
   translate([0, -thickness, 0]) cube([breadboard_cover + thickness, breadboard_length + 2 * thickness, elevation_height + breadboard_height]);
   translate([thickness, 0, 0]) cube([breadboard_cover + thickness, breadboard_length, elevation_height + breadboard_height + thickness]);
}

// breadboard holder
difference() {
    translate([elevation_x_offset + thickness, (length - elevation_length) / 2, 0]) cube([elevation_width, elevation_length, elevation_height]);
    translate([elevation_x_offset + thickness + 2 , (length - elevation_length) / 2 - 1, 6]) cube([breadboard_thickness, elevation_length + 2, elevation_height]);
}
}

module cap() {
    difference() {
        translate([-thickness, -thickness, -thickness]) cube([width + 2 * thickness + 1 + 2 * thickness, length + 2 * thickness + 1 + 2 * thickness, cap_heigth]);
        cube([width + 2 * thickness + 1, length + 2 * thickness + 1, cap_heigth]);
        translate([width /4, length/2, -thickness - 1]) cylinder(d=microfone_diameter-2, h=thickness+2);
    }
    
    translate([width /4 - 4, length/2 - (microfone_diameter+2)/2, 0]) difference() {
        cube([8, microfone_diameter+2, 4]);
        translate([-1, 1, 0]) cube([10, microfone_diameter, 2.5]);
        translate([-1, 2, 1]) cube([10, microfone_diameter-2, 4]);
    }
}

cap();