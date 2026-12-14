include <./lib/threads.scad>

diameter = 20;

middle = 10;

upper_diameter = 27 + 0.5;
difference() {
    cylinder(d=upper_diameter + 2, 7);
    translate([0, 0, -1]) metric_thread (diameter=upper_diameter, pitch=0.5, length=7 + 2, internal=false);
}

difference() {
    translate([0, 0, 7]) cylinder(d1=upper_diameter + 2, d2=20, h=middle);
    translate([0, 0, 7]) cylinder(d1=upper_diameter, d2=20-2, h=middle);
}


translate([0, 0, middle + 7]) difference() {
    metric_thread (diameter=20, pitch=0.5, length=5, internal=true);
    translate([0, 0, -1]) cylinder(d=20-2, 7);
}
