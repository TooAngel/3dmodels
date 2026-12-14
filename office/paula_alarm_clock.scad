knob_diameter = 11;
knob_height = 6;

connector_diameter = 4;
connector_height = 6;
connector_inner_diameter = 2.4;

cylinder(d=knob_diameter, h=knob_height);
$fn = 80;

translate([0, 0, knob_height]) difference() {
    cylinder(d=connector_diameter, h=connector_height);
    cylinder(d=connector_inner_diameter, h=connector_height + 1, $fn = 8);
}
