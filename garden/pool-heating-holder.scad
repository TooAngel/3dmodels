border_diameter = 58;
tube_diameter = 9;
thickness = 4;
tube_outter = tube_diameter + 2 * thickness;
height = 2 * tube_outter;

$fn=80;



module tubeHolder() {
 difference() {
  cube([tube_outter, tube_outter, 20]);
  translate([tube_outter/2,tube_outter/2, -1]) cylinder(d=tube_diameter, h=22);
}
}

difference() {
    cylinder(d=border_diameter + 2 * thickness, h=height);
    translate([0, 0, -1]) cylinder(d=border_diameter, h=height + 2);
    translate([-border_diameter / 2, 0, -1]) cube([border_diameter + 2, border_diameter + 2, height + 2]);
}

//translate([border_diameter /2 , 0, 0]) cube([thickness, 20, height]);


translate([border_diameter / 2 + tube_outter, 0, 0]) rotate([90, 0, 180]) tubeHolder();
translate([border_diameter / 2 + tube_outter, 0, tube_outter]) rotate([90, 0, 180]) tubeHolder();

translate([-10, -border_diameter / 2 - tube_outter, 0]) rotate([90, 0, 90]) tubeHolder();
translate([-10, -border_diameter / 2 - tube_outter, tube_outter]) rotate([90, 0, 90]) tubeHolder();