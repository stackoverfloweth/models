// Sifter basket for the cat scoop. Replaces the filter module in
// cat-scoop-with-bags.scad.
//
// The back opening is the filter's mating socket, clipped from
// cat-scoop-filter.stl. That bore and flange are what slip over the body,
// so they are the original mesh, not a redraw. The body seats in the lower
// ~15mm of the bore (flange at z=-70.9, contact ends near z=-57). The mesh
// is kept up through z=socket_z, where the neck is still a closed ring.
//
// Above that, the basket takes its slot pattern from sifter.stl:
// 1/8 in by 3/8 in capsules on a 1/2 in grid, rows shifted 1/4 in across
// and 5/16 in along. The rim slopes from a low front lip to a tall back,
// the same way the sifter does. The sifter's handle is left off — the
// scoop body is the handle.
//
// parts_scale matches cat-scoop-with-bags.scad, so this seats on the
// scaled body the same way filter() does. Slot numbers below are before
// that scale.

$fn = 48;
parts_scale = 1.25;

socket_z = -40;

slot_w = 3.175;          // 1/8 in
slot_len = 9.525;        // 3/8 in
slot_pitch = 12.7;       // 1/2 in
slot_stagger_x = 6.35;   // 1/4 in
slot_stagger_z = 7.9375; // 5/16 in

// Rim, in the same frame as the filter mesh. The front wall of the neck
// sits near y=-41; the lip there is low, and the rim climbs to a tall
// back. Ratio of lip height to back height matches sifter.stl.
rim_y0 = -52;
rim_y1 = 28;
rim_z0 = -24;
rim_z1 = 66;

function rim_z(y) =
  let(t = min(1, max(0, (y - rim_y0) / (rim_y1 - rim_y0))))
  rim_z0 + (rim_z1 - rim_z0) * t;

module mating_socket() {
  intersection() {
    import("cat-scoop-filter.stl");
    translate([-100, -80, -90])
      cube([200, 160, socket_z + 90]);
  }
}

module neck_section() {
  projection(cut = true)
  translate([0, 0, -socket_z])
  import("cat-scoop-filter.stl");
}

module basket_tube() {
  overlap = 2;
  // A hair oversized so the tube swallows the mesh cut instead of leaving
  // two coincident skins. The bore this changes is above where the body seats.
  translate([0, 0, socket_z - overlap])
  linear_extrude(height = rim_z1 + 4 - (socket_z - overlap), convexity = 8)
    offset(delta = 0.2)
      neck_section();
}

// Volume under the sloping rim. The basket tube is intersected with this,
// so the front wall stops at the lip and the back wall runs full height.
module rim_solid() {
  step = 4;
  for (y = [rim_y0:step:rim_y1 - step]) {
    hull() {
      translate([-90, y, -90])
        cube([180, 0.2, rim_z(y) + 90]);
      translate([-90, y + step, -90])
        cube([180, 0.2, rim_z(y + step) + 90]);
    }
  }
  translate([-90, rim_y1, -90])
    cube([180, 50, rim_z1 + 90]);
}

// Capsule standing up (long axis Z), driven through the back wall along Y.
module slot_back(x, z) {
  translate([x, 22, z - slot_len / 2])
  hull() {
    rotate([-90, 0, 0])
      cylinder(d = slot_w, h = 28);
    translate([0, 0, slot_len])
      rotate([-90, 0, 0])
        cylinder(d = slot_w, h = 28);
  }
}

// Same capsule, driven through both side walls along X.
module slot_sides(y, z) {
  translate([-80, y, z - slot_len / 2])
  hull() {
    rotate([0, 90, 0])
      cylinder(d = slot_w, h = 160);
    translate([0, 0, slot_len])
      rotate([0, 90, 0])
        cylinder(d = slot_w, h = 160);
  }
}

module sifter_slots() {
  // Clear of the socket mesh, and one margin down from the rim.
  // Odd rows sit 5/16 in above the even row and 1/4 in to the side.
  z0 = socket_z + 8 + slot_len / 2;
  margin = 5;

  for (i = [0:7]) {
    z_even = z0 + i * slot_pitch;
    z_odd = z_even + slot_stagger_z;
    if (z_even + slot_len / 2 < rim_z1 - margin)
      for (x = [-2:2])
        slot_back(x * slot_pitch, z_even);
    if (z_odd + slot_len / 2 < rim_z1 - margin)
      for (x = [-2:2]) {
        xx = x * slot_pitch + slot_stagger_x;
        // Flat back of the neck ends near |x| = 33. Keep the capsule on it.
        if (abs(xx) <= 26)
          slot_back(xx, z_odd);
      }
  }

  // Side walls. Only where the sloping rim still clears a whole slot.
  // y stays on the flat of the side, inboard of the back-wall curve.
  for (i = [0:7]) {
    z_even = z0 + i * slot_pitch;
    z_odd = z_even + slot_stagger_z;
    for (y = [-1:1]) {
      y_even = y * slot_pitch;
      y_odd = y_even + slot_stagger_x;
      if (z_even + slot_len / 2 < rim_z(y_even) - margin)
        slot_sides(y_even, z_even);
      if (z_odd + slot_len / 2 < rim_z(y_odd) - margin)
        slot_sides(y_odd, z_odd);
    }
  }
}

module sifter() {
  scale(parts_scale)
  difference() {
    union() {
      mating_socket();
      intersection() {
        basket_tube();
        rim_solid();
      }
    }
    sifter_slots();
  }
}

sifter();
