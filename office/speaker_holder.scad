speaker_height = 43;
holder_width = 20;
holder_depth = 32;

thickness = 1;

latch = 5;

$fn=80;

module screw() {
    rotate([90, 0, 0]) {
        cylinder(5, d=3.2);
        translate([0, 0, 5]) cylinder(2, d1=3.2, d2=5.2);
    }
}

rotate([0, -90, 0]) difference() {
    cube([holder_width, holder_depth + 2 * thickness, speaker_height + 2 * thickness]);
    translate([-1, thickness, thickness]) cube([holder_width + 2, holder_depth, speaker_height]);
    translate([-1, 2 * thickness + 1, thickness + latch]) cube([holder_width + 2, holder_depth, speaker_height- 2 * latch]);
    
    translate([holder_width / 2, -5, 10]) rotate([180, 0, 0]) screw();
translate([holder_width / 2, -5, 33]) rotate([180, 0, 0]) screw();
}

