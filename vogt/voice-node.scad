mic_diameter = 15;
mic_height = 4;

width = 60; //52;
length = 29;

height = 30;

thickness = 1;

cap_height = 7;

module clip() {
    translate([-mic_diameter/2, 0, 0]) {
        cube([mic_diameter, 2, mic_height]);
        translate([0, 0, mic_height]) cube([mic_diameter, 4, thickness]);
    }
}

module cap() {
    cap_width = height + 2 + 2 * thickness;
    cap_length = length + 2 + 2 * thickness;
    difference() {
        cube([cap_width + 2 * thickness, cap_length + 2 * thickness, cap_height]);
        translate([thickness, thickness, thickness]) cube([cap_width, cap_length, cap_height]);
        for (x = [4: 2: 15]){
            for (y = [4: 2: 15]){
                translate([thickness + x, 2 * thickness + y, -1]) cylinder(d=1.5, h=thickness + 2);
            }
        }
    }

    translate([mic_diameter/2 + 2 * thickness, 2 * thickness, thickness]) clip();
    translate([mic_diameter/2 + 2 * thickness, mic_diameter + 3.5 + 2 * thickness, thickness]) rotate([0, 0, 180]) clip();

}

//cap();

module case() {
    difference() {
        cube([width + 2 + 2 * thickness, length + 2 + 2 * thickness, height + 2 * thickness]);
        translate([thickness, thickness, thickness]) cube([width + 2 + 2 * thickness, length + 2, height]);
        translate([thickness + 1, (length + 2 + 2 * thickness) / 2, 10]) rotate([0, -90, 0]) cylinder(d=10,thickness+2);
        for (x = [5: 2: width-5]){
            for (y = [5: 2: (length + 2 + 2 * thickness)-5]){
                translate([x, y, -1]) cylinder(d=1.5, h=thickness + 2);
            }
        }
    }
    cube([width + 2 + 2 * thickness, 2 + 2 * thickness, 2 * thickness + 4]);
    translate([0, length, 0]) cube([width + 2 + 2 * thickness, 2 + 2 * thickness, 2 * thickness + 4]);
}
//case();

lengthV2 = 72;
widthV2 = 27;
heightV2 = 30;
thicknessV2 = 1;

module caseV2() {
    difference() {
        cube([widthV2 + 2 * thickness, lengthV2 + 2 * thickness, heightV2 + 2 * thickness]);
        translate([thickness, thickness, thickness]) cube([widthV2, lengthV2, height + thickness + 1]);
        translate([10, 2, 7]) rotate([90, 0, 0]) cylinder(d=15,thickness+2);
        //for (x = [3.5: 3.3: widthV2]){
        //    for (y = [3.5: 3.3: lengthV2]){
        //        translate([x, y, -1]) cylinder(d=1.5, h=thickness + 2);
        //    }
        //}
        
        for (x = [5: 2: 15]){
            for (z = [5: 2: 15]){
                translate([x, lengthV2 + 2 * thickness + 1, z + 10]) rotate([90, 0, 0]) cylinder(d=1.5, h=thickness + 2);
            }
        }
    }
    cube([3 * thickness, lengthV2, 5]);
    translate([widthV2 - 1, 0, 0]) cube([3 * thickness, lengthV2, 5]);
    
    translate([0, 2 * thickness + lengthV2, 30]) rotate([90, 90, 0]) {
        translate([mic_diameter/2 + 2 * thickness, 2 * thickness, thickness]) clip();
        translate([mic_diameter/2 + 2 * thickness, mic_diameter + 3.5 + 2 * thickness, thickness]) rotate([0, 0, 180]) clip();
    }
}

//caseV2();

module capV2() {
    cube([widthV2 + 2 * thickness, lengthV2 + 2 * thickness, thickness]);
    difference() {
        translate([thickness, thickness, thickness]) cube([widthV2, lengthV2, 3]);
        translate([2 * thickness, 2 * thickness, thickness]) cube([widthV2 - 2 * thickness, lengthV2 - 2 * thickness, 3 + 1]);
    }
}

capV2();
