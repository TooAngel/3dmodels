//GardenaPro();


module GardenaPro()
{
    mr=2.4;
  difference()
    {
  union()
      {  
    cylinder(r=34/2,h=2,$fn=90);
    difference()
    {
    translate([0,0,2])cylinder(r=26/2,h=8,$fn=90);
    translate([0,0,6+4])AussenRadius();
    }
    
    translate([0,0,5])cylinder(r=20.35/2,h=9,$fn=90);
    translate([0,0,14])cylinder(d1=20.35,d2=23.45,h=1,$fn=90);
    translate([0,0,15])cylinder(r=23.45/2,h=4,$fn=90);
    
    translate([0,0,19])cylinder( h= 1, d1=23.45,  d2=22.45,$fn=90  );
    
    difference()
    {
    translate([0,0,20])
      minkowski($fn=90)
    {
cylinder(r=(22.45-(2*mr))/2,h=13.5-(2*mr),$fn=90);
sphere(mr);
}
    translate([0,0,23.5])Dichtungsring();
}
    }
  cylinder(r=14/2,h=70,center = true,$fn=90);
}
    }


module Dichtungsring()
    {
        difference(){
   cylinder(r=24/2,h=3,$fn=90);
  cylinder(r=18.1/2,h=4,$fn=90);
        }}
        
        
        module AussenRadius()
        {ar=4;
            
            
             
rotate_extrude(convexity = 10, $fn = 100)
translate([(20.35+2*ar)/2, 0, 0])
circle(r = ar, $fn = 100);
            }