height = 8 + 0.4;
width = 1 + 0.3;
depth = 5;
hole = 20;

diameter = 30;

difference() {
    cube([width + 2, depth + 1, height + 2]);
    translate([1, -1, 1]) cube([width, hole, height]);
}
difference() {
    translate([(width + 2) / 2, depth + diameter / 2, 0]) cylinder(d=diameter, h=height + 2);
    translate([1, -1, 1]) cube([width, hole, height]);
}