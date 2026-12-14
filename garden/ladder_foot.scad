width = 30;
length = 16;
height = 20;

foot_height = 3;

$fn=90;

rotate([90, 0, 0]) translate([4, 2, foot_height]) {
    minkowski() {
        cube([width-4, length-4, height]);
        cylinder(r=2, h=1);
    }
}

 //minkowski() {
 //       cube([width + 4, length + 4, foot_height]);
 //       sphere(r=1);
 //   }

difference() {
    translate([17, -28, 0]) cylinder(r=30, h = 16);
    translate([-13, -63, -1]) cube([60, 60, 20]);
}