outter = 34;
inner = 30;
holder = 37;
holder_height = 2.5;
height=30;

difference() {
    cylinder(d=outter, h=height);
    cylinder(d=inner, h=height);
}

difference() {
    cylinder(d=holder, h=holder_height);
    cylinder(d=inner, h=holder_height);
}