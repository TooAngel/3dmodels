width = 13;

$fn = 80;

difference() {
    cube([width, width, 3]);
    translate([width/2, width/2, -0.5]) cylinder(d1=3, d2=7, 4);
}