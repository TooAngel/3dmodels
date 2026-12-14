diameter = 5.5;
width = 10;
height = 16; //36
axis_diameter = 4.3;

axis_length = 25;

$fn = 60;

difference() {
    cube([width, width, height]);
    translate([width / 2, width / 2, 1]) cylinder(d=diameter, h=height);
    translate([width / 2, -1, axis_diameter / 2 + 1]) rotate([-90, 0, 0]) cylinder(d=axis_diameter, h=axis_length + 2);
}

translate([width + 5, 0, 0]) cylinder(d=axis_diameter - 0.5, h=axis_length);