width = 210;
depth = 170;

segment_width = 60;
sigment_depth = 80;

thickness = 1;

module inletOutter() {
        polyhedron(
      points=[ [0,0,0],[segment_width,0,0],[0,sigment_depth,0],[segment_width,sigment_depth,0], // base points
               [10,10,30],[segment_width-10,10,30],[10,sigment_depth-10,30],[segment_width-10,sigment_depth-10,30]  ],                                 // top points
      faces=[ [4,5,1,0], [0,2,6,4], [1,3,7,5], [2,3,7,6],
        [3,2,0,1], [4,5,7,6]
    ]);
}

module inlet() {
    difference() {
    inletOutter();
    polyhedron(
      points=[ [1,1,-1],[segment_width-9,1,-1],[1,sigment_depth-9,-1],[segment_width-9,sigment_depth-9,-1], // base points
               [11,11,28],[segment_width-19,11,28],[11,sigment_depth-19,28],[segment_width-19,sigment_depth-19,28]],
      faces=[ [4,5,1,0], [0,2,6,4], [1,3,7,5], [2,3,7,6],
        [3,2,0,1], [4,5,7,6]
    ]);
            
    }
}

difference() {
    cube([width, depth, thickness]);
    translate([10, 4, -1]) cube([segment_width, sigment_depth, 3]);
    translate([75, 4, -1]) cube([segment_width, sigment_depth, 3]);
    translate([140, 4, -1]) cube([segment_width, sigment_depth, 3]);
    translate([10, 88, -1]) cube([segment_width, sigment_depth, 3]);
    translate([75, 88, -1]) cube([segment_width, sigment_depth, 3]);
    translate([140, 88, -1]) cube([segment_width, sigment_depth, 3]);
}

translate([10, 4, 0]) inlet();
translate([75, 4, 0]) inlet();
translate([140, 4, 0]) inlet();
translate([10, 88, 0]) inlet();
translate([75, 88, 0]) inlet();
translate([140, 88, 0]) inlet();

