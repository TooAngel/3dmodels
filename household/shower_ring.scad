inner = 10;
outter = 14;
height = 4;

difference() {
    cylinder(d=outter, h=height);
    translate([0, 0, -1]) cylinder(d=inner, h=height + 2);
}