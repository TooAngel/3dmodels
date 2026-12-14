include <../lib/threads.scad>

connector_height = 15;
connector_diameter = 35;
thickness = 3;

thread_depth = 5;

//$fn = 60;


module connector () {
include <../lib/water_house_connector.scad> // http://www.thingiverse.com/thing:14028
}

rotate([90, 0, 0]) {
    translate([0, 0, connector_height]) connector();
    difference() {
        cylinder(d=connector_diameter + thickness, connector_height);
        translate([0, 0, -1]) metric_thread(connector_diameter + thickness / 2, thread_depth, connector_height + 2, internal=true);
    }
}