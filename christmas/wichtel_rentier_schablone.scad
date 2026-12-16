// Schablone: Wichtel- und Rentierspur nebeneinander, zum Bepudern
// (Mehl/Puderzucker durch die Aussparungen streuen)
$fn = 64;

margin = 25;     // seitlicher Rand (quer zur Laufrichtung) zum Daneben-Pudern
t      = 0.8;    // Plattendicke
r_c    = 8;      // Eckradius

plate_w = 180;   // Gesamtbreite der Platte
steps  = 4;      // Abdruecke pro Spur
L_w    = 30;     // Laenge Wichtel-Schuhabdruck
L_r    = 28;     // Laenge Rentier-Huf
// Platte = steps * pitch, Abdruecke mittig -> Rand vorn/hinten je pitch/2.
// So passt die naechste Auflage nahtlos an (gerade Schrittzahl haelt links/rechts).
pitch  = plate_w / steps;
row_gap = 46;    // Abstand der beiden Spuren (Mitte zu Mitte)

plate   = [ plate_w, row_gap + 2*16 + 2*margin ];

// Wichtel-Schuh: Ballen + Absatz mit Taille, Spitze zeigt +Y
module wichtel(L) {
  w = L*0.42;
  offset(r=-L*0.06) offset(r=L*0.06)
  union() {
    translate([0, L*0.2])  scale([w/2,    L*0.30]) circle(1);
    translate([0,-L*0.27]) scale([w*0.40, L*0.23]) circle(1);
    hull() {
      translate([0, L*0.02]) circle(w*0.24);
      translate([0,-L*0.12]) circle(w*0.24);
    }
  }
}

// Rentier-Huf: zwei Klauen mit Spalt + zwei kleine Afterklauen, Spitze zeigt +Y
module rentier(L) {
  gap = L*0.09;
  module klaue()
    intersection() {
      hull() {
        translate([L*0.14, -L*0.05]) scale([L*0.18, L*0.30]) circle(1);
        translate([L*0.08,  L*0.36]) circle(L*0.07);
      }
      translate([gap/2, -L]) square(2*L);
    }
  klaue();
  mirror([1,0]) klaue();
  for (s=[-1,1]) translate([s*L*0.24, -L*0.54]) scale([L*0.06, L*0.08]) circle(1);
}

// Spur: links/rechts abwechselnd, Laufrichtung +X
module trail(y, side_off) {
  x0 = -(steps-1)*pitch/2;
  for (i=[0:steps-1]) {
    side = (i%2==0) ? 1 : -1;
    translate([x0 + i*pitch, y + side*side_off])
      rotate(-90 + side*8)
        mirror([side<0?1:0,0]) children();
  }
}

difference() {
  linear_extrude(t)
    offset(r=r_c) offset(delta=-r_c) square(plate, center=true);
  translate([0,0,-1]) linear_extrude(t+2) {
    trail( row_gap/2, L_w*0.2) wichtel(L_w);
    trail(-row_gap/2, L_r*0.2) rentier(L_r);
  }
}
echo(plate=plate);
