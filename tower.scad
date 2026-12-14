width = 20;
height = 10;

for (i = [0:5]) {
    color([i/5, 1/(i+1), i%2]) translate([0, i * (height + 1)]) square([width, height]);
}