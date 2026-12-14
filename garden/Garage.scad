
show_new = false;

thickness = 26; // 26 cm
width = 650; // 6.5 m
length = 900; // 9m
height = 250; // 2.5m


bike_step_distance_inside = 320; // 3.2m measured only in the room
bike_step_height = 20; // guestimate

office_fenster_distance_inside_back = 30; // 30cm measured only in the room from the back
office_middle_distance = 300; // 3m from the door

window_width = 83;
window_height = 50; // guestimate
widnows_z_offset = 80; // guestimate

guest_window_1 = 150; // 1m not sure if back or front
guest_window_2 = 100; // 1.5m  not sure if back or front

/**
guest length = 5.5m (does that fit?)

**/


middle_wall_office_distance = 280; // 2.8m
divider_wall_guest_distance = 300; // 3m
inner_wall_thickness = 15; // 15cm

// Frame
difference() {
    // outter
    cube([width, length, height + thickness]);
    
    // walls cutout
    translate([thickness, thickness, thickness]) cube([width - 2 * thickness, length - 2 * thickness, height + thickness]);
    
    // guest window 1
    translate([width - thickness - 1, thickness + guest_window_1, widnows_z_offset + thickness]) cube([thickness + 2, window_width, window_height]);

    // guest window 2
    translate([width - thickness - 1, length - thickness - office_middle_distance - inner_wall_thickness - guest_window_2 - window_width, widnows_z_offset + thickness]) cube([thickness + 2, window_width, window_height]);
    
    // office window
    translate([width - thickness - 1, length - thickness - office_fenster_distance_inside_back - window_width, widnows_z_offset + thickness]) cube([thickness + 2, window_width, window_height]);
    
    // entrance
    if (show_new) translate([width - thickness - 1, 450, thickness]) color("red") cube([thickness + 2, 100, 200]);
}


y_wall_office = length - thickness - middle_wall_office_distance - inner_wall_thickness; // position
// office middle wall
difference() {
    translate([0, y_wall_office, 0]) cube([width, inner_wall_thickness, height]);
        // new office door
    if (show_new) translate([450, y_wall_office - 1, thickness]) color("red") cube([100, inner_wall_thickness + 2, 200]);
}

// guest divider wall
x_wall_guest = width - thickness - divider_wall_guest_distance - inner_wall_thickness;
length_guest = length - thickness - middle_wall_office_distance;
difference() {
    translate([x_wall_guest, 0, 0]) cube([inner_wall_thickness, length_guest, height]);
    if (show_new) translate([x_wall_guest - 1, 450, thickness]) color("red") cube([thickness + 2, 100, 200]);
}

y_wall_new = 400;
// new wall
if (show_new) difference() {
    translate([x_wall_guest, y_wall_new, 0]) color("red") cube([width - x_wall_guest, inner_wall_thickness, height]);
        // new office door
    translate([x_wall_guest + 140, y_wall_new - 1, 0]) color("red") cube([100, inner_wall_thickness + 2, 200]);
}

// bike step // TODO why is there a small piece
// length should be 2.2m  - calculated (239)
step_length = length - thickness - office_middle_distance -bike_step_distance_inside - inner_wall_thickness;
echo(step_length);
translate([0, thickness + bike_step_distance_inside, thickness]) cube([width - office_middle_distance - thickness, step_length, bike_step_height]);

if (show_new) 
    translate([0, y_wall_new, 0]) color("red") cube([width - divider_wall_guest_distance, inner_wall_thickness, height]);
