$fn = 100;
gap = 25;
width = 14;
height = 40;

module stop_gap() {
  difference() {
    translate([0, 0, gap/2])
    cube([width, height, gap], center=true);

    translate([0, height/4, 0])
    screw();

    translate([0, -height/4, 0])
    screw();
  }
}

module screw(height=100) {
  head_height = 5;
  translate([0, 0, head_height/2])
  union() {
    cylinder(d1=8.2, d2=4, h=head_height, center=true);
    translate([0, 0, height/2])
    cylinder(d=4, h=height, center=true);
  }
}

stop_gap();