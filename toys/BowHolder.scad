plate_width = 90;
plate_depth = 30;
plate_height = 2;

arrow_diameter = 13;
arrow_holder_thickness = 1;
arrow_holder_opening = 9;
arrow_holder_height = 3;
arrow_distance = 18;

bow_thickness = 23;
bow_holder_thickness = 3;
bow_holder_height = 10;

$fn = 80;

module arrow_holder() {
    translate([0, -arrow_holder_height/2, 0]) cube([arrow_distance, arrow_holder_height, arrow_holder_height]);
    translate([arrow_distance + arrow_diameter / 2, 0, 0]) difference() {
        cylinder(d=arrow_diameter + 2 * arrow_holder_thickness, arrow_holder_height);
        translate([0, 0, -1]) cylinder(d=arrow_diameter, arrow_holder_height + 2);
        translate([0, -arrow_holder_opening / 2, -1]) cube([arrow_holder_opening, arrow_holder_opening, arrow_holder_height + 2]);
    }
}

module bow_holder() {
   cube([bow_thickness, bow_holder_thickness, bow_holder_thickness]);
   translate([bow_thickness, 0, 0]) cube([bow_holder_thickness, bow_holder_thickness, bow_holder_height]);
}


difference() {
    cube([plate_width, plate_depth, plate_height]);
    translate([10, 5, -1]) cylinder(d=4, plate_height + 2);
    translate([plate_width - 10, 5, -1]) cylinder(d=4, plate_height + 2);
}
translate([10, plate_depth / 2, 0]) rotate([0, -90, 90]) arrow_holder();
translate([35, plate_depth / 2, 0]) rotate([0, -90, 90]) arrow_holder();
translate([60, plate_depth / 2, 0]) rotate([0, -90, 90]) arrow_holder();

translate([80, plate_depth / 2, 0]) rotate([0, -90, -90]) bow_holder();