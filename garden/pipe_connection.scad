diameter = 34;
thickness = 2;
height = 30; //60;

difference() {
    cylinder(d=diameter, h=height);
    cylinder(d=diameter - 2*thickness, h=height);
}