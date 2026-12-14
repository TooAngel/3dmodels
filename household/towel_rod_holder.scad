rod_diameter = 28;
thickness = 4;

length = 20;

distance = 100;

plate_length = 45;

translate([rod_diameter/2 + thickness, length, distance]) rotate([90, 0, 0]) difference() {
    cylinder(d=rod_diameter + 2 * thickness, h= 20);
    translate([0, 0, -1]) cylinder(d=rod_diameter, h= 22);
}

difference() {
    translate([0, -plate_length / 2 + length / 2, 0]) cube([rod_diameter + 2 * thickness, plate_length, thickness]);
    translate([(rod_diameter + 2 * thickness) / 2, length / 2 - length / 2 - 6, -1]) cylinder(d=7, h=thickness+2);
    translate([(rod_diameter + 2 * thickness) / 2, length / 2 + length / 2 + 6, -1]) cylinder(d=7, h=thickness+2);
}

difference() {
    cube([rod_diameter + 2 * thickness, length, distance]);
    translate([rod_diameter/2 + thickness, length, distance]) rotate([90, 0, 0]) 
    translate([0, 0, -1]) cylinder(d=rod_diameter, h= 22);
}