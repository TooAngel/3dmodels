tube_outter_diameter = 10;
hole_diameter = 27;

outter_diameter = 35;
thickness = 2;

difference() {
    cylinder(d=outter_diameter, thickness);
    cylinder(d=tube_outter_diameter, thickness);
}

difference() {
    cylinder(d=hole_diameter, 2 * thickness);
    cylinder(d=tube_outter_diameter, 2 * thickness);
}