triangle_height = 11;
triangle_depth = 16;
triangle_width = 31;

metal_width = 27;
metal_depth = 12;
metal_height = 1;

clip_width = 8;
clip_depth = 3;
clip_height = 1;

screw_width = 10;
screw_depth = 7;
screw_thickness = 2;

screw_diameter = 3;

screw_outter_diameter = 8;
screw_outter_height = 6;

screw_inner_diameter = 6;

$fn = 80;

module cornerCut() {
    difference() {
        cube([5, 5, triangle_height + 1]);
        translate([0, 0, -1]) cylinder(d=7, triangle_height+3);
    }
}


difference() {
    rotate([-30, 0, 0]) cube([triangle_width, triangle_depth, triangle_height]);
    translate([-1, -1, -triangle_height]) cube([triangle_width + 2, 2 * triangle_depth + 2, triangle_height]);
    rotate([30, 0, 180]) translate([-3.5, -3.5, 0]) cornerCut();
    translate([triangle_width, 0, 0]) rotate([0, -30, 270]) translate([-3.5, -3.5, 0]) cornerCut();
        rotate([-30, 0, 0]) translate([2, 1.5, triangle_height - metal_height]) cube([metal_width, metal_depth, metal_height + 1]);
}

rotate([-30, 0, 0]) translate([4, metal_depth - 1, triangle_height - metal_height]) cylinder(d=1, 1);
rotate([-30, 0, 0]) translate([triangle_width - 4, metal_depth - 1, triangle_height - metal_height]) cylinder(d=1, 1);
rotate([-30, 0, 0]) translate([triangle_width / 2, triangle_depth / 2, triangle_height - metal_height]) cylinder(d=2, 2);


translate([triangle_width/2 - screw_width/2 + 1, triangle_depth + 3, 1]) cube([clip_width, clip_depth, clip_height]);

module screwClip() {
    translate([triangle_width/2 - screw_width/2, -screw_depth + 1, 0]) cube([screw_width, screw_depth, screw_thickness]);
    rotate([-20, 0, 0]) {
        translate([triangle_width/2, -screw_depth + 1, 0]) cylinder(d=screw_width, screw_thickness);
        translate([triangle_width/2, -screw_depth + 1, 0]) cylinder(d=screw_outter_diameter, screw_outter_height);
    }
}

module screw() {
    difference() {
        screwClip();

        translate([triangle_width/2, -screw_depth + 1, -1]) cylinder(d=screw_inner_diameter, 5);
        rotate([-20, 0, 0]) {
            translate([triangle_width/2, -screw_depth + 1, screw_outter_height-1]) cylinder(d=screw_diameter, screw_thickness + 2);
            translate([triangle_width/2, -screw_depth + 1, -1]) cylinder(d=screw_inner_diameter, screw_outter_height);
        }
    }
}

screw();