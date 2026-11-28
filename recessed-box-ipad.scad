$fn=100;
gang_box_width = 74;
gang_box_height = 119;
gang_box_depth = 6;

difference() {
    union() {
        translate([0, -25.4, 0])
        import("/Users/evansutherland/Downloads/iPad Mini 6 Magnetic Wall Mount Block 2 v4.stl");
        
        translate([0, 0, -3.5])
        cube([gang_box_height, 40, gang_box_depth+1], true);
    }

    translate([0, 0, -3.5])
    cube([gang_box_height/2, 40, gang_box_depth+1], true);

    translate([0, 0, -4])
    cube([gang_box_height, gang_box_width, gang_box_depth], true);

    screw_holes();
}

module screw_holes() {
    gap=84;
    
    translate([-gap/2, 0, 0])
    cylinder(h=100, d=3, center=true);
    translate([gap/2, 0, 0])
    cylinder(h=100, d=3, center=true);
}