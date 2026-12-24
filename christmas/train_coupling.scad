// Coupling between the wagons of the Christmas tree train.
// Hook on one side, plate with a slotted ball pin on the other.
// Length, height and rod thickness measured, the rest estimated from photos.
// Prints lying on its side without supports: hook and pin are flush with the
// bed, so the pin is flattened to the rod thickness.
$fn = 48;

length = 28;
height = 17;
rod = 3;

hook_depth = 11.6;    // axis of the end bar to axis of the arm
nose = 4.3;           // axis of the end bar to centre of the nose tip
plate_y = 6;          // axis of the lower bar to the inner plate face
plate_thickness = 1.8;
plate_width = 6;       // at the round end
plate_width_hook = 4.8;
pin_x = 21.7;
ball_d = 4.2;
ball_y = 3.4;         // ball centre
neck_d = 2.5;
slot = 0.8;           // original 0.4, wider so that it prints open

// true: centred like the original, only for comparing with the photos
original = false;

r = rod / 2;
end_x = length - r;
bar_y = height - rod;
plate_z = original ? -plate_width / 2 : -r;
plate_drop = original ? 0 : (plate_width - plate_width_hook) / 2;

// rod with an octagonal section, flat on the bed
module joint() {
  hull() {
    cylinder(d = rod, h = rod - 1.2, center = true);
    cylinder(d = rod - 1.2, h = rod, center = true);
  }
}

module bar(a, b) {
  hull() {
    translate(a) joint();
    translate(b) joint();
  }
}

module hook() {
  bar([nose, bar_y], [0, bar_y]);
  bar([0, bar_y], [0, 0]);
  bar([0, 0], [hook_depth, 0]);
  // arm, widening towards the plate
  hull() {
    translate([hook_depth, 0]) joint();
    translate([hook_depth - r, plate_y, -r]) cube([6, 0.5, rod]);
  }
}

module plate() {
  x0 = hook_depth - r;
  translate([0, plate_y + plate_thickness, plate_z + plate_width / 2])
    rotate([90, 0, 0])
      linear_extrude(plate_thickness)
        hull() {
          translate([x0, -plate_width_hook / 2 - plate_drop]) square([1, plate_width_hook]);
          translate([end_x - plate_width / 2, 0]) circle(d = plate_width);
        }
}

module pin() {
  difference() {
    intersection() {
      union() {
        translate([pin_x, ball_y, 0]) sphere(d = ball_d);
        translate([pin_x, plate_y + 0.1, 0]) rotate([90, 0, 0])
          cylinder(d = neck_d, h = plate_y - ball_y);
      }
      if (!original) cube([200, 200, rod], center = true);
    }
    translate([pin_x - slot / 2, ball_y - ball_d, -5])
      cube([slot, plate_y - ball_y + ball_d, 10]);
  }
}

translate([0, 0, original ? 0 : r]) {
  hook();
  plate();
  pin();
}
