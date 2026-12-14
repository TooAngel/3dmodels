include <../lib/threads.scad>

outside = 62;
inside = 42;

height = 18;

thickness = 3;
module connector () {
include <../lib/water_house_connector.scad> // http://www.thingiverse.com/thing:14028
}

difference() {
   cylinder(height, d=outside+thickness);
   metric_thread(outside, 3, height - thickness);
   translate([0, 0, height - thickness - 1]) cylinder(thickness + 2, d=20); 
}

translate([0, 0, height - thickness]) connector();

