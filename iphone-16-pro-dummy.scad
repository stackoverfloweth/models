// Dummy iPhone 16 Pro (solid display model)
// Print screen-side down on the bed, no supports needed
// Sovol SV06, 0.4 mm nozzle

// === Key dimensions (Apple spec) ===
phone_l = 149.6;        // Height (mm)
phone_w = 71.5;         // Width (mm)
phone_t = 8.25;         // Thickness (mm)
corner_r = 11;          // Plan-view corner radius (mm)
edge_r = 2.0;           // Rounded edge on back side (mm)
bed_chamfer = 0.6;      // Chamfer on the bed-side (screen) edge (mm)

// Screen (printed face down; recessed ring suggests the bezel)
bezel = 2.5;            // Bezel width (mm)
screen_inset = 0.4;     // Screen recess depth (mm)

// Camera plateau (back, top-left when viewed from back)
cam_size = 36;          // Plateau square (mm)
cam_r = 8;              // Plateau corner radius (mm)
cam_h = 1.2;            // Plateau height above back (mm)
lens_d = 12.5;          // Lens ring diameter (mm)
lens_h = 1.0;           // Lens height above plateau (mm)
lens_inset = 4.5;       // Plateau edge to lens-ring edge margin (mm)

// Side features
btn_len = 9; btn_h = 0.6;   // Button protrusion
$fn = 60;

module rrect(l, w, r) {
    hull() for (x=[-1,1], y=[-1,1])
        translate([x*(w/2-r), y*(l/2-r)]) circle(r);
}

// Body: z=0 is screen face on the bed
module body() {
    hull() {
        // chamfered bottom
        translate([0,0,0]) linear_extrude(0.01) offset(delta=-bed_chamfer) rrect(phone_l, phone_w, corner_r);
        translate([0,0,bed_chamfer]) linear_extrude(0.01) rrect(phone_l, phone_w, corner_r);
        // rounded back edge
        translate([0,0,phone_t-edge_r]) linear_extrude(0.01) rrect(phone_l, phone_w, corner_r);
        translate([0,0,phone_t-0.01]) linear_extrude(0.01) offset(delta=-edge_r) rrect(phone_l, phone_w, corner_r-edge_r);
    }
}

module screen_recess() {
    translate([0,0,-0.01]) linear_extrude(screen_inset+0.01)
        offset(delta=-bezel) rrect(phone_l, phone_w, corner_r);
}

module camera() {
    // back viewed from behind, top-left; phone x flipped because back faces up here
    cx = -(phone_w/2 - 4 - cam_size/2);  // back view: top-left = -x
    cy = phone_l/2 - 4 - cam_size/2;
    translate([cx, cy, phone_t-0.01]) {
        linear_extrude(cam_h+0.01) rrect(cam_size, cam_size, cam_r);
        // three lenses in triangle
        for (p=[[-7.5, 7.5],[-7.5,-7.5],[7.5,0]])
            translate([p[0], p[1], cam_h]) cylinder(d=lens_d, h=lens_h);
        // flash/lidar dots
        for (p=[[8,10],[8,-10]]) translate([p[0],p[1],cam_h]) cylinder(d=4, h=0.4);
    }
}

module buttons() {
    // right side (power/camera control) and left side (action, vol), printed-frame mirrored
    for (y=[10, -25]) // power + camera control side
        translate([-phone_w/2 + 0.3, y, phone_t/2]) cube([btn_h*2, btn_len, 2.2], center=true);
    translate([phone_w/2, 52, phone_t/2]) cube([btn_h*2, 6, 2.2], center=true);   // action
    for (y=[36, 20]) translate([phone_w/2, y, phone_t/2]) cube([btn_h*2, 10, 2.2], center=true); // volume
}

module bottom_cutouts() {
    // USB-C and speaker holes on the bottom edge
    translate([0,-phone_l/2+1, phone_t/2]) cube([9, 3, 3], center=true);
    for (x=[-1,1], i=[1:4])
        translate([x*(5+i*3.2), -phone_l/2+1, phone_t/2]) rotate([90,0,0]) cylinder(d=1.4, h=3, center=true);
}

difference() {
    union() { body(); camera(); buttons(); }
    screen_recess();
    bottom_cutouts();
}
