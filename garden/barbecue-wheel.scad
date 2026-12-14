height=30;
diameter=147;
hole=8;


difference() {
    cylinder(d=diameter, h=height);
    translate([0, 0, 2]) cylinder(d=diameter-4, h=height);
    translate([0, 0, -1]) cylinder(d=hole, h=height+2);
}

difference() {
    translate([0, 0, 2]) cylinder(d=hole+8, h=height - 2);
    translate([0, 0, -1]) cylinder(d=hole, h=height+2);
}

translate([4, -1, 0]) cube([diameter/2-4, 2, height]);
rotate([0, 0, 90]) translate([4, -1, 0]) cube([diameter/2-4, 2, height]);
rotate([0, 0, 180]) translate([4, -1, 0]) cube([diameter/2-4, 2, height]);
rotate([0, 0, 270]) translate([4, -1, 0]) cube([diameter/2-4, 2, height]);