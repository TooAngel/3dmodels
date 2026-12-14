roll_diameter = 25;
roll_length = 20;

stick_length = 35;
stick_diameter = 3.8;

stick_translate_offset = (stick_length - roll_length) / 2;

$fn=100;

cylinder(d=roll_diameter, roll_length);
translate([0, 0, -stick_translate_offset]) cylinder(d=stick_diameter, stick_length);