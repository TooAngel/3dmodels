

width = 10;
depth = 10;
thickness = 1;

width_holder = 8;
height_holder = 8;

smaller = 6;
wider = 7;

cube([width, depth, thickness]);

translate([1, 0, 0]) difference() {
    cube([width_holder, depth, height_holder]);
    translate([depth / 2 - 1, 9, height_holder-1]) rotate([90, 0, 0]) cylinder(d=smaller, 3);
    translate([depth / 2 - 1, 6, height_holder-1]) rotate([90, 0, 0]) cylinder(d=wider, 7);
    translate([depth / 2 - 1, 12, height_holder-1]) rotate([90, 0, 0]) cylinder(d=wider, 3);
}
    
    