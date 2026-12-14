outter_diameter = 73;
inner_diameter = 68;
height = 30;

$fn=100;

difference() {
    cylinder(d1=outter_diameter, d2=inner_diameter, h=height);
    translate([0, 0, 1]) cylinder(d1=outter_diameter-2, d2=inner_diameter-2, h=height);
}