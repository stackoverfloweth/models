$fn = 100;
bag_width = 64;
bag_height = 32;
bag_skin = 5;
// How far the thumb screw sits behind the old dowel station. The head
// overlaps the stem shoulder by a couple of millimetres. The bag box
// length follows the back of the handle, not this gap.
finger_room = 1;
// Extra height above the roll. The outer top and bottom are set once
// the T ears exist, so the lid height can include them.
bag_z_extra = 5;
// The bag's body face. Local +X is world +Y, and local Y is world Z.
bag_y_shift = 61.25;
bag_z_shift = bag_height / 2 + bag_skin;
hole_diameter = 30;
parts_scale = 1.25;

// The roll pin is no longer the bag retainer. part="pin" still builds it.
pin_d        = 7.0;
pin_length   = bag_width + 10 + 8;
groove_depth = 1.0;   // how deep the groove is cut
groove_width = 1.5;   // width of groove channel
groove_pos   = 4.0;   // distance from pin end to groove center

// Handle. One clamp on the filter head. The split boss closes with the
// collar. The dowel hole stays clear of the dowel with the gap shut, so
// the collar can pull snug on the body.
// The same gap is cut through the filter wall, the collar, and the boss,
// or the inner tube would hold the clamp open.
//
// The dowel is straight and sits where the thumb screw used to be. The
// screw is on the basket side of that hole. The bag box extends back so
// the tower stays on the lid. An M4 bolt through the tower keeps the
// dowel in the box. Loosen the thumb screw and the head lifts off the
// top. The knob is on the +X lug. The nut pocket opens on the -X lug
// and holds an M5x0.8 nut.
//
// part="ring" is the earlier separate clamp, kept so that STL can be rebuilt.
// part: preview, plate, body, unit, ring, dowel, cut, filter, pin, door
part = "preview";

dowel_d         = 19.05; // 3/4 in. 15.875 = 5/8 in, 25.4 = 1 in
dowel_clearance = 0.50;  // bore over dowel_d, so wood or the print slides
dowel_print_d   = dowel_d - 0.25;
dowel_hole_d    = dowel_d + dowel_clearance;
boss_wall       = 5.5;
boss_od         = dowel_hole_d + 2 * boss_wall;
dowel_pin_d     = 4.5;   // M4 clearance in the bag tower
dowel_lock_d    = 5.5;   // wider hole in the dowel, so the slip fit still passes the bolt
// ISO 4032 M4 nut: 7mm across flats, 3.2mm thick. The pocket is shallow
// so a few millimetres of tower wall stay between the nut and the bore.
m4_nut_af       = 7.0 + 0.40;
m4_pocket       = 2.4;

// Bag outer sits on z=0 with the lid at z=42. The roll cavity opens out
// the back. A sliding door on that opening keeps the spare bags in, and
// a slit in the floor feeds the bag nearest the opening out the bottom.
// The tower bites the lid. The seat height is set with the lid, below.
socket_h      = 36;
socket_depth  = 30;

// Section of the scaled filter the ring is cut from. Unscaled z=-67 is the
// closed tube just above the flange: outer 143.25 x 103.98, front at y=51.99.
filter_clamp_z = -67;
filter_half_x  = 71.62; // scaled outer half-width at that section
filter_half_y  = 51.99;

// 0.7mm all around, so it slides on. The 8mm slot closes about 1.3mm of
// radius, which takes up that clearance and pulls the band snug.
ring_clearance = 0.7;
ring_wall      = 8;
clamp_gap      = 8;
clamp_bolt_d   = 6.6;   // M6 clearance. The 9.81mm nut is an M6 nut.
clamp_nut_size = 9.81;  // measured across flats
clamp_nut_fit  = 0.40;  // pocket is this much larger, so the nut drops in
clamp_nut_af   = clamp_nut_size + clamp_nut_fit;
clamp_nut_h    = 5.6;   // pocket depth. A standard M6 nut is 5mm thick.
lug_t          = 16;

// Knurled head from the test fit. The pocket is larger than the head so
// the knurl can turn, and shallow so most of the head stays out to grip.
hand_head_d   = 24;
hand_pocket_d = 27;
hand_pocket_h = 6;
hand_wall     = 4;
ring_h        = hand_pocket_d + 2 * hand_wall;

// part="ring" keeps its boss just behind the basket. The handle dowel
// is placed with the clamp, behind the thumb screw.
dowel_y = -(filter_half_y + ring_clearance + boss_od / 2 + 0.8);

// Filter seats over the body. The rim stops in the bore near unscaled
// z=-57, and the flange hangs below that. The ring's bottom is the
// clamp section, just above the flange.
body_top_z     = 141.48 * parts_scale;
filter_seat_z  = -57;
filter_z_shift = body_top_z - filter_seat_z * parts_scale;
ring_z0        = filter_z_shift + filter_clamp_z * parts_scale;

// Kept so part="ring" still describes the old separate clamp.
ring_pin_z = ring_z0 + ring_h / 2;

module rest() {
  scale(parts_scale)
  import("cat-scoop-rest.stl");
}

// The socket (negative Z, including the flange) is clipped straight out of
// the original mesh, so the fit with the other parts stays the same.
// Above that, the arched tip is replaced by a straight extrusion of the
// cross-section — a square end — and sifting slots are cut through the sides.
filter_square_from = -5.5;  // inside the solid rib above the original slot row
filter_z_max = 70.875;

// Collar and dowel clamp, in scaled filter coordinates. The flange bottom
// is the print bed. The band follows the filter: the wide flange up to its
// shoulder, then the tube, then an 8mm fairing into the wall. It stays
// below the side sift slots (those start at scaled z=-45). The slot cuts
// the filter wall on the same gap, so the socket can close.
filter_z_min = -filter_z_max * parts_scale;
// Shoulder where the flange steps in to the tube, and the top of the
// closed tube (the back opens just above this).
flange_top_z = -67.5 * parts_scale;
tube_top_z   = -40 * parts_scale;
collar_z0    = filter_z_min;
collar_z1    = tube_top_z;
taper_h      = 8;
// Inner half-width of the socket on X, unscaled, at the clamp section.
// filter_fit adds filter_loose mm there. The screw takes that room back up.
filter_bore_x = 53.68;
filter_loose  = 0.65;
filter_fit    = 1 + filter_loose / (filter_bore_x * parts_scale);
unit_gap      = 6;     // closes unit_gap/(2*pi) mm of radius, about 0.95
collar_out    = 5.5;
collar_in     = 2.2;
collar_h      = collar_z1 - collar_z0;
pocket_roof   = 4;     // material above the round head pocket
// ISO 4032 M5x0.8 nut: 8mm across flats, 4.7mm thick.
// The pocket is larger by the fit allowance so the nut drops in.
unit_bolt_d   = 5.5;
unit_nut_af   = 8.0 + 0.40;
unit_nut_h    = 4.7 + 0.50;
// Closing the gap shrinks the boss and the body socket by the same radius.
// dowel_clamp_left is the room still around the dowel after the lugs meet,
// so the screw can pull the collar up snug without the bore being the stop.
dowel_clamp_left = 2;
dowel_clamp_d = dowel_d + 2 * (unit_gap / (2 * PI) + dowel_clamp_left);
head_boss_od  = dowel_clamp_d + 2 * boss_wall;
unit_bore_r   = dowel_clamp_d / 2;
// Thumb screw sits on the basket side of the dowel. The dowel takes the
// station the screw used to occupy, so the 27mm pocket still clears the bore.
// Knob on the +X lug, nut on the -X lug.
bolt_clear    = 1.2;
dowel_swap    = unit_bore_r + bolt_clear + hand_pocket_d / 2;
handle_y      = dowel_y - finger_room - dowel_swap;
unit_y_bolt   = handle_y + dowel_swap;
unit_bolt_z   = filter_z_min + collar_h - pocket_roof - hand_pocket_d / 2;
// Lugs wrap the pocket: 3.5mm toward the dowel, 6mm toward the basket.
unit_lug_y0   = unit_y_bolt - hand_pocket_d / 2 - 3.5;
unit_lug_y1   = unit_y_bolt + hand_pocket_d / 2 + 6;
// Plastic between the roll-cavity cap and the body's back face.
cavity_back_gap = 2.5;

// A fat T on the top and bottom of the door. Shoulders on the box trap
// the head, so the door slides sideways and stays on when turned over.
// The bag box corners are square. The door ends stay rounded.
face_t       = 2.2;  // face proud of the shell, same solid as the opening
// The opening face stops at the back of the handle boss. The tower
// fillet sits just inside that, so the dowel socket stays on the lid.
tower_foot = 2;
box_back = -(handle_y - head_boss_od / 2 + bag_y_shift + face_t)
           - bag_height / 2 - bag_skin;
door_clear   = 0.35;
plate_t      = 2.2;  // door face
stem_t       = 1.8;  // narrow neck of the T
stem_x       = 2.2;
head_t       = 4.8;  // fat crossbar
head_x       = 2.4;
track_bite   = 4.0;  // shoulders bite into the face so they fuse
door_w       = bag_width + 2 * bag_skin; // full width of the square opening
door_end     = 2;    // round on the vertical edges of the door
slit_gap     = 8;    // bag feeds out through this
slit_inset   = 5;
feed_w       = 24;   // centered channel from the opening into the slit

function bag_x0() = -(bag_height / 2 + bag_skin + box_back);
function opening_face_x() = bag_x0() - face_t;
// Bottom T. The top one is the mirror. Outer is away from the mouth.
function head_inner_y() = head_outer_y() + head_t;
function stem_outer_y() = head_outer_y() + (head_t - stem_t) / 2;
function stem_inner_y() = stem_outer_y() + stem_t;
function head_face_x() = opening_face_x() - door_clear;
function head_tip_x() = head_face_x() - head_x;
function stem_tip_x() = head_tip_x() - stem_x;
function plate_outer_x() = stem_tip_x() - plate_t;
// The whole T sits outside the roll. The inner track wall lands on the
// cavity wall, so the mouth stays a full roll diameter.
function head_outer_y() = -(bag_height / 2) - door_clear - 1.1 - head_t;
// Outer face of each T ear. The box top and bottom come out to this
// so the track sits even with the shell.
function track_outer_y() = head_outer_y() - door_clear - 0.8;
track_proud = -(bag_height / 2 + bag_skin) - track_outer_y();
bag_top_z = bag_height + 2 * bag_skin + bag_z_extra + track_proud;
socket_z0     = bag_top_z - 1.4;
socket_top    = socket_z0 + socket_h;
dowel_z0      = socket_top - socket_depth;
socket_pin_z  = socket_top - 9;
// Door bows out around the roll. Flat across the crown would sit this
// far out for the whole height.
door_roll_gap = 0.8;
function door_arc_ri() = bag_height / 2 + door_roll_gap;
function door_crown_x() = bag_x0() + 1 - door_arc_ri() - plate_t;
unit_thread   = unit_gap + 2 * lug_t - hand_pocket_h;
// Rounds the clamp outline in plan, and the top edge of the whole stem.
clamp_round   = 6;
boss_lip      = 3;

// Straight shaft ends just above the filter-head bore. The dome above
// that leads the head on. Prints standing on the seated end.
dowel_clamp_top = filter_z_shift + collar_z1 - dowel_z0;
dowel_past      = 3;
dowel_straight  = dowel_clamp_top + dowel_past;
dowel_length    = dowel_straight + dowel_print_d / 2;

echo(str("Dowel print height ", dowel_length, " mm, straight, y ", handle_y,
  ", screw y ", unit_y_bolt,
  ", tip ", dowel_past + dowel_print_d / 2, " mm past the clamp"));
echo(str("Bag box top z ", bag_top_z, " mm, extends back ", box_back,
  " mm. Roll centers span ", 22 + box_back,
  " mm. Opening y ", opening_face_x() - bag_y_shift,
  ", handle back y ", handle_y - head_boss_od / 2));
echo(str("Bag door ", door_w, " mm wide, arc crown x ", door_crown_x(),
  ", roll gap ", door_roll_gap, " mm. Mouth is ", bag_height + bag_z_extra,
  " mm tall. Clearance ", door_clear, " mm. Floor slit ", slit_gap,
  " mm, ", slit_inset, " mm in from the opening. A ", feed_w,
  " mm channel brings that slit through the front of the bottom T. -Z side continues through the track, arrow points +Z"));
echo(str("Clamp bore ", dowel_clamp_d, " mm. Radial room on the dowel when the body is snug: ",
  (dowel_clamp_d - dowel_d) / 2 - filter_loose,
  " mm, and when the lugs meet: ", dowel_clamp_left, " mm"));
echo(str("Filter fit ", filter_fit, "  adds ", filter_loose, " mm on the wide axis"));
echo(str("Clamp gap ", unit_gap, " mm closes ", unit_gap / (2 * PI), " mm of radius"));
echo(str("Bag lock M4, ", socket_pin_z - dowel_z0,
  " mm from the seated end, nut pocket ", m4_nut_af, " mm across flats"));
echo(str("Nut pocket ", unit_nut_af, " mm across flats, ", unit_nut_h, " mm deep"));
echo(str("Thread from head seat to outer nut face ", unit_thread, " mm"));

// The mesh below the cut keeps one row of back slots. Measured off the STL:
// opening 7.96 wide, pitch 13.375, capsule tops at z=-7.45. The rib between
// those openings is the margin every new slot keeps — between neighbors,
// above that row, and in from the rim.
filter_slot_w = 7.96;
filter_slot_pitch = 13.375;
filter_margin = filter_slot_pitch - filter_slot_w;
filter_row1_top = -7.45;
filter_slot_x0 = -25.92;
// Five columns line up with that original row. One extra column on each
// side, same pitch, sits on the square end only — the mesh has no hole
// there to line up with. Both stop about one margin short of the corner.
filter_slot_xs = [for (i = [-1:5]) filter_slot_x0 + i * filter_slot_pitch];

// Two equal rows fill the square end. Same margin above the original row,
// between the rows, and below the rim.
filter_band_bottom = filter_row1_top + filter_margin;
filter_band_top = filter_z_max - filter_margin;
filter_row_len = (filter_band_top - filter_band_bottom - filter_margin) / 2;

module filter_kept() {
  intersection() {
    import("cat-scoop-filter.stl");
    // from below the mating face up to the cut plane
    translate([-100, -100, -80])
      cube([200, 200, filter_square_from + 80]);
  }
}

module filter_section_at_cut() {
  projection(cut = true)
  translate([0, 0, -filter_square_from])
  import("cat-scoop-filter.stl");
}

module filter_square_end() {
  overlap = 0.4;
  translate([0, 0, filter_square_from - overlap])
  linear_extrude(height = filter_z_max - (filter_square_from - overlap), convexity = 8)
  filter_section_at_cut();
}

// Capsule lying along Z, driven through the part along X (side walls).
module filter_side_slot(y, z, length, width) {
  for (x0 = [-66, 46])
    translate([x0, y, z])
    hull() {
      rotate([0, 90, 0])
        cylinder(d = width, h = 20);
      translate([0, 0, length - width])
        rotate([0, 90, 0])
          cylinder(d = width, h = 20);
    }
}

// Capsule lying along Z, driven through the back wall along Y.
module filter_back_slot(x, z, length, width) {
  translate([x, 32, z])
  hull() {
    rotate([-90, 0, 0])
      cylinder(d = width, h = 20);
    translate([0, 0, length - width])
      rotate([-90, 0, 0])
        cylinder(d = width, h = 20);
  }
}

module filter() {
  // XY is a hair over parts_scale so the socket is loose on the body.
  // The dowel clamp takes that clearance back up.
  scale([parts_scale * filter_fit, parts_scale * filter_fit, parts_scale])
  difference() {
    union() {
      filter_kept();
      filter_square_end();
    }

    // Back slots. The inner five line up with the original row. The outer
    // two are square-end only, at the same pitch.
    for (x = filter_slot_xs) {
      for (i = [0:1]) {
        bottom = filter_band_bottom + i * (filter_row_len + filter_margin);
        filter_back_slot(x, bottom + filter_slot_w/2, filter_row_len, filter_slot_w);
      }
    }

    // Deep cheek. The flat (about y=2 to y=22, both sides) holds one slot
    // at this margin; the old pair was 3.2mm apart and the rear one sat in
    // the corner. Stops where the cheek's front edge rises into the slot.
    filter_side_slot(13, -36 + filter_slot_w/2, 14, filter_slot_w);

    // Square-end cheeks, same rows and margin as the back. The section's
    // front tip is y=15.2; the slot starts one margin above that.
    side_y = 15.2 + filter_margin + filter_slot_w/2;
    for (i = [0:1]) {
      bottom = filter_band_bottom + i * (filter_row_len + filter_margin);
      filter_side_slot(side_y, bottom + filter_slot_w/2, filter_row_len, filter_slot_w);
    }
  }
}

// Same placement for the box and the door, so the preview cannot drift.
module bag_place() {
  translate([0, -bag_y_shift, bag_z_shift])
  rotate([0, 90, 0])
  rotate([0, 0, 90])
    children();
}

// Basket, drawn here. Open tube, floor at the bottom, rim at body_top_z.
// Square in plan: a rounded rectangle, easing out toward the rim.
// The back is flat across the bag joint so the box welds on a square face.
// The wall swells into the socket outline in the same fine slices as the
// collar fairing, then the lip is that outline, straight, so the head still seats.
body_wall  = 3.2;
body_floor = 3;
body_back_y = bag_z_shift - bag_y_shift - 0.5;
// Flat back runs 1mm past the bag lid so the taller top still welds on.
body_flat_z = bag_top_z + 1;
// V inside the front of the opening, just under the rim. The point sits
// about a third of the way across, the same reach as the old basket.
wedge_tip_y = 18;
wedge_tip_z = body_top_z - 16;
wedge_bot_z = body_top_z - 41;
wedge_top_z = body_top_z - 3;
// The round section is reached here, then thin slices swell into the lip.
// Same pitch as the collar fairing. The lip stays the socket outline above.
flare_z0 = 118;
flare_z1 = 158;
flare_steps = 140;

echo(str("Body shell ", body_top_z, " mm tall, flat back at y ", body_back_y));
echo(str("Opening wedge tip y ", wedge_tip_y, ", z ", wedge_tip_z));

module body_round(hx, hy, r) {
  offset(r = r)
    square([hx * 2 - r * 2, hy * 2 - r * 2], center = true);
}

// Rounded rectangle with the back cut flat. The two creases are rounded
// so the flat face meets the sides cleanly. The flat stays at body_back_y.
module body_flat(hx, hy, r) {
  rad = 2;
  offset(r = rad)
    offset(delta = -rad)
      intersection() {
        body_round(hx, hy, r);
        translate([-200, body_back_y])
          square([400, 200]);
      }
}

// Outline the filter socket closes on, sampled all the way around so the
// band stays round and the collar can seat evenly.
function clamp_pts() = [
    [ 66.78,   0.00],
    [ 66.86,   3.50],
    [ 66.93,   7.03],
    [ 67.01,  10.61],
    [ 67.09,  14.26],
    [ 67.17,  18.00],
    [ 67.25,  21.85],
    [ 67.24,  25.81],
    [ 66.61,  29.66],
    [ 65.31,  33.28],
    [ 63.38,  36.59],
    [ 60.87,  39.53],
    [ 57.81,  42.00],
    [ 54.23,  43.92],
    [ 50.15,  45.16],
    [ 45.58,  45.58],
    [ 41.13,  45.68],
    [ 37.06,  45.76],
    [ 33.31,  45.85],
    [ 29.82,  45.92],
    [ 26.55,  45.99],
    [ 23.47,  46.06],
    [ 20.53,  46.12],
    [ 17.73,  46.18],
    [ 15.02,  46.24],
    [ 12.41,  46.30],
    [  9.85,  46.35],
    [  7.35,  46.41],
    [  4.88,  46.46],
    [  2.44,  46.51],
    [  0.00,  46.57],
    [ -2.44,  46.62],
    [ -4.91,  46.67],
    [ -7.40,  46.72],
    [ -9.94,  46.78],
    [-12.55,  46.84],
    [-15.24,  46.89],
    [-18.02,  46.95],
    [-20.93,  47.02],
    [-23.99,  47.08],
    [-27.22,  47.15],
    [-30.67,  47.23],
    [-34.37,  47.31],
    [-38.38,  47.40],
    [-42.76,  47.49],
    [-47.39,  47.39],
    [-51.60,  46.46],
    [-55.34,  44.82],
    [-58.59,  42.57],
    [-61.32,  39.82],
    [-63.49,  36.66],
    [-65.06,  33.15],
    [-65.97,  29.37],
    [-66.23,  25.42],
    [-66.31,  21.55],
    [-66.40,  17.79],
    [-66.48,  14.13],
    [-66.55,  10.54],
    [-66.63,   7.00],
    [-66.71,   3.50],
    [-66.78,   0.00],
    [-66.86,  -3.50],
    [-66.93,  -7.03],
    [-67.01, -10.61],
    [-67.09, -14.26],
    [-67.17, -18.00],
    [-67.25, -21.85],
    [-67.24, -25.81],
    [-66.61, -29.66],
    [-65.31, -33.28],
    [-63.38, -36.59],
    [-60.87, -39.53],
    [-57.81, -42.00],
    [-54.23, -43.92],
    [-50.15, -45.16],
    [-45.58, -45.58],
    [-41.13, -45.68],
    [-37.06, -45.76],
    [-33.31, -45.84],
    [-29.82, -45.92],
    [-26.55, -45.99],
    [-23.47, -46.06],
    [-20.53, -46.12],
    [-17.73, -46.18],
    [-15.02, -46.24],
    [-12.40, -46.30],
    [ -9.85, -46.35],
    [ -7.35, -46.41],
    [ -4.88, -46.46],
    [ -2.44, -46.51],
    [ -0.00, -46.56],
    [  2.44, -46.62],
    [  4.91, -46.67],
    [  7.40, -46.72],
    [  9.94, -46.78],
    [ 12.55, -46.84],
    [ 15.24, -46.89],
    [ 18.02, -46.95],
    [ 20.93, -47.02],
    [ 23.99, -47.08],
    [ 27.22, -47.15],
    [ 30.67, -47.23],
    [ 34.37, -47.31],
    [ 38.38, -47.39],
    [ 42.76, -47.49],
    [ 47.39, -47.39],
    [ 51.60, -46.46],
    [ 55.34, -44.82],
    [ 58.59, -42.57],
    [ 61.32, -39.82],
    [ 63.49, -36.66],
    [ 65.06, -33.15],
    [ 65.98, -29.37],
    [ 66.23, -25.42],
    [ 66.31, -21.55],
    [ 66.40, -17.79],
    [ 66.48, -14.13],
    [ 66.55, -10.54],
    [ 66.63,  -7.00],
    [ 66.71,  -3.50]
];

module body_clamp() {
  polygon(clamp_pts());
}

// Rounded rectangle the lip eases away from: 65 by 45.4, corner 20.
// Same angles as clamp_pts, one sample every 3 degrees.
function mid_reach(ang) =
  let(
    hx = 65,
    hy = 45.4,
    rad = 20,
    ix = hx - rad,
    iy = hy - rad,
    dx = cos(ang),
    dy = sin(ang),
    ax = abs(dx),
    ay = abs(dy),
    tv = ax > 1e-8 ? hx / ax : 1e9,
    th = ay > 1e-8 ? hy / ay : 1e9
  )
  (tv * ay <= iy + 1e-6 && tv <= th) ? tv
  : (th * ax <= ix + 1e-6) ? th
  : let(
      b = ax * ix + ay * iy,
      c = ix * ix + iy * iy - rad * rad
    )
    b + sqrt(max(0, b * b - c));

// Zero slope at both ends, so the curve meets the tube and the lip.
function lip_ease(t) =
  let(u = t < 0 ? 0 : (t > 1 ? 1 : t))
  u * u * u * (u * (u * 6 - 15) + 10);

function lip_pt(i, s) =
  let(
    ang = i * 3,
    reach = mid_reach(ang),
    b = clamp_pts()[i],
    dx = cos(ang),
    dy = sin(ang)
  )
  [
    (1 - s) * reach * dx + s * b[0],
    (1 - s) * reach * dy + s * b[1]
  ];

function lip_pts(s) = [for (i = [0 : 119]) lip_pt(i, s)];

module body_lip(s) {
  polygon(lip_pts(s));
}

module body_bottom() { body_flat(61.2, 41.5, 16); }
module body_bag()    { body_flat(63.2, 43.6, 18); }
module body_mid()    { body_lip(0); }

module body_inset() {
  offset(delta = -body_wall)
    children();
}

module body_span(z0, z1) {
  hull() {
    translate([0, 0, z0])
      linear_extrude(height = 0.4, convexity = 4)
        children(0);
    translate([0, 0, z1])
      linear_extrude(height = 0.4, convexity = 4)
        children(1);
  }
}

module lip_slice(s, inner) {
  if (inner)
    body_inset() body_lip(s);
  else
    body_lip(s);
}

// Stacked rings, each a hair taller than the pitch so they fuse.
// Same idea as the collar fairing: a quick run of waves, not long slopes.
module body_flare(inner = false) {
  span = flare_z1 - flare_z0;
  pitch = span / flare_steps;
  for (i = [0 : flare_steps])
    translate([0, 0, flare_z0 + pitch * i])
      linear_extrude(i == flare_steps ? 0.5 : pitch + 0.3, convexity = 6)
        lip_slice(lip_ease(i / flare_steps), inner);
}

module body_outer() {
  union() {
    body_span(0, body_flat_z) { body_bottom(); body_bag(); }
    body_span(body_flat_z, flare_z0) { body_bag(); body_mid(); }
    body_flare(false);
    translate([0, 0, flare_z1])
      linear_extrude(height = body_top_z - flare_z1, convexity = 6)
        body_clamp();
  }
}

module body_void() {
  union() {
    body_span(body_floor, body_flat_z) {
      body_inset() body_bottom();
      body_inset() body_bag();
    }
    body_span(body_flat_z, flare_z0) {
      body_inset() body_bag();
      body_inset() body_mid();
    }
    body_flare(true);
    translate([0, 0, flare_z1])
      linear_extrude(height = body_top_z - flare_z1 + 1, convexity = 6)
        body_inset() body_clamp();
  }
}

// The prism is wider than the basket. The outer solid trims it, so the
// wedge fills the front of the opening and stays inside the wall.
module body_wedge() {
  intersection() {
    rotate([0, -90, 0])
      linear_extrude(height = 160, center = true)
        polygon([
          [wedge_tip_z, wedge_tip_y],
          [wedge_bot_z, 45],
          [wedge_top_z, 45]
        ]);
    body_outer();
  }
}

module body_shell() {
  union() {
    difference() {
      body_outer();
      body_void();
    }
    body_wedge();
  }
}

module body() {
  difference() {
    union() {
      body_shell();
      bag_place()
        color("red")
          bag();

      bag_socket();
    }

    // Side slots that hold the next bag. A taper through both walls,
    // narrower at the rim and stopping higher on the side.
    slot_z0 = body_top_z - 18;
    slot_z1 = body_top_z + 3;
    half_bot = 1;
    half_top = 3;
    rotate([0, -90, 0])
      linear_extrude(500, center = true)
        polygon([
          [slot_z0, -half_bot],
          [slot_z0,  half_bot],
          [slot_z1,  half_top],
          [slot_z1, -half_top]
        ]);

    cylinder(h=10, d=hole_diameter);
  }
}

module bag() {
  // Local X is the back (−) / front (+) depth. Local Y is up. Local Z
  // is the box width. The bottom, the lid, and the front stay put. The
  // back grows. The front face is square so it welds to the body.
  // The opening end, including the proud face and the bottom edge, is
  // square. Shoulders there trap the door's T heads.
  // The lid stays flat so the tower has a seat.
  x0 = bag_x0();
  x1 = bag_height / 2 + bag_skin;
  y0 = -(bag_height / 2 + bag_skin);
  y1 = bag_height / 2 + bag_skin + bag_z_extra;
  z0 = -(bag_width / 2 + bag_skin);
  z1 = bag_width / 2 + bag_skin;
  joint = 14; // square depth at the body face
  h = y1 - y0;
  face_x = x0 - face_t;
  // Just past the outer shoulder, so the notch opens the whole front of the T.
  feed_x0 = stem_tip_x() - 0.2;
  rear = body_back_y + bag_y_shift - cavity_back_gap - bag_height / 2;

  // Opening end, proud face included. Square corners. The far end overlaps
  // the joint block so the two fuse.
  module opening_plan() {
    translate([face_x, z0])
      square([x1 - face_x - joint + 1, z1 - z0]);
  }

  // Full-width, full-height face that joins the body.
  module joint_plan() {
    translate([x1 - joint, z0])
      square([joint, z1 - z0]);
  }

  // The channel is subtracted after the tracks, or the bottom T
  // would fill the notch back in.
  difference() {
    union() {
      difference() {
        union() {
          // Profile is depth × width. Rotated so the extrusion stands up.
          // z=0 of the extrusion is the lid. The bottom edge stays square.
          translate([0, y1, 0])
          rotate([90, 0, 0])
          union() {
            linear_extrude(h)
              joint_plan();
            linear_extrude(h)
              opening_plan();
          }
          // Top and bottom skins brought out to the T ears. They overlap
          // the shell so the track reads as one face with the box.
          // Bottom ends on the body's back face so it does not lip under the basket.
          translate([face_x, track_outer_y(), z0])
            cube([
              body_back_y + bag_y_shift - face_x,
              y0 + 0.2 - track_outer_y(),
              z1 - z0
            ]);
          translate([face_x, y1 - 0.2, z0])
            cube([x1 - face_x, track_proud + 0.2, z1 - z0]);
        }
        // The cap stops just outside the body, so the rolls use the length
        // and the joint wall stays solid. The upper cap is the same round
        // lifted by the extra headroom, so the back wall reaches the ceiling.
        // The floor stays on the lower round.
        hull() {
          translate([rear, 0, 0])
            cylinder(h = bag_width, d = bag_height, center = true);
          translate([rear, bag_z_extra, 0])
            cylinder(h = bag_width, d = bag_height, center = true);
          // Centered just inside the opening, so the roll mouth stays open.
          translate([x0 + 1, 0, 0])
            cylinder(h = bag_width, d = bag_height, center = true);
        }
        // Headroom above the roll tunnel, out to the center of the back cap.
        translate([x0 + 1, bag_height / 2 - 0.4, -bag_width / 2])
          cube([
            rear - (x0 + 1),
            bag_z_extra + 0.4,
            bag_width
          ]);
        // Mouth through the face. The track shoulders sit outside this cut.
        translate([face_x - 1, -bag_height / 2, -bag_width / 2])
          cube([face_t + bag_skin + 1, bag_height + bag_z_extra, bag_width]);
        // Floor slit, full cavity width, just inside the opening.
        // The bag nearest the door drops through it. Cut past the
        // outer skin, which now sits out at the T.
        translate([x0 + slit_inset, track_outer_y() - 1, -bag_width / 2])
          cube([slit_gap, -14 - (track_outer_y() - 1), bag_width]);
      }
      // Shoulders in front of each T head. The head cannot pull off.
      opening_tracks();
      // One end only. The door still comes off the other end.
      door_stop();
    }
    // Centered channel from in front of the bottom T back into the slit.
    // Narrow enough that the track remains on both sides. It starts past
    // the outer shoulder, so the notch is open through the whole front T.
    translate([feed_x0, head_outer_y() - door_clear - 2, -feed_w / 2])
      cube([
        (x0 + slit_inset + slit_gap) - feed_x0,
        (-bag_height / 2 + 6) - (head_outer_y() - door_clear - 2),
        feed_w
      ]);
  }
}

// Track for one T. A shoulder stands in front of each ear, and a web
// back into the face ties both shoulders to the shell.
module opening_tracks() {
  c = door_clear;
  half = door_w / 2;
  sx0 = stem_tip_x() + c;
  sx1 = head_tip_x() - c;
  face = opening_face_x();
  bite1 = face + track_bite;

  module box(x0, x1, y0, y1) {
    translate([x0, y0, -half])
      cube([x1 - x0, y1 - y0, door_w]);
  }

  module side(sign) {
    module at(x0, x1, a, b) {
      // Bottom uses the track stations. Top is the mirror, lifted by the
      // extra headroom so the lip still lands on the cavity wall.
      box(x0, x1,
        sign < 0 ? a : -b + bag_z_extra,
        sign < 0 ? b : -a + bag_z_extra);
    }
    // Outer ear: wall past the head, then the shoulder in front of it.
    at(sx0, sx1, head_outer_y() - c - 0.8, stem_outer_y() - c);
    at(sx1 - 0.4, bite1, head_outer_y() - c - 0.8, head_outer_y() - c);
    // Inner ear.
    at(sx0, sx1, stem_inner_y() + c, head_inner_y() + c + 0.35);
    at(sx0, bite1, head_inner_y() + c, head_inner_y() + c + 1.1);
  }

  // Web behind both tracks, from the outer wall through the inner wall.
  // The outer part of it lands in the shell. That ties the shoulders on.
  wall0 = head_outer_y() - c - 0.8;
  wall1 = head_inner_y() + c + 1.1;
  box(face, bite1, wall0, wall1);
  box(face, bite1, -wall1 + bag_z_extra, -wall0 + bag_z_extra);

  for (sign = [-1, 1])
    side(sign);
}

// The -Z side wall continues through the track. Outer face is flush with
// the box, full height. The door closes against the inner face. +Z stays open.
module door_stop() {
  c = door_clear;
  half = door_w / 2;
  face = opening_face_x();
  bite1 = face + track_bite;
  x_out = stem_tip_x() + c;
  // Full height of the side, and out far enough to close the track
  // that now stands proud of the box.
  y0 = min(-(bag_height / 2 + bag_skin), head_outer_y() - c - 0.8);
  y1 = max(bag_height / 2 + bag_skin + bag_z_extra,
           -head_outer_y() + bag_z_extra + c + 0.8);
  z_out = -half;
  z_in = -half + bag_skin - c;
  translate([x_out, y0, z_out])
    cube([bite1 - x_out, y1 - y0, z_in - z_out]);
}

// Arrow on the outer face, pointing +Z. That is the way the door
// slides once it is against the stop. Cut in, so the upright face prints.
// The face curves away from the crown, so the cut reaches past the barbs.
module door_arrow() {
  reach = 1.4;
  translate([door_crown_x() + reach, 0, 0])
    rotate([0, -90, 0])
      linear_extrude(reach + 0.25)
        polygon([
          [-10, -2.0],
          [  3, -2.0],
          [  3, -5.5],
          [ 10,  0.0],
          [  3,  5.5],
          [  3,  2.0],
          [-10,  2.0]
        ]);
}

// Closed door, in bag-local coordinates. The plate is one arc around the
// roll: the crown stands out where the cylinder is, and the top and bottom
// tuck back into the T. The outer arc stays inside the mouth so it clears
// the track. Upright edges stay rounded.
module bag_door() {
  half = door_w / 2;
  r = door_end;
  cx = bag_x0() + 1;
  ri = door_arc_ri();
  ro = ri + plate_t;
  // Outer arc stops short of the track lip, which sits on the cavity wall.
  amax = asin((bag_height / 2 - door_clear) / ro);
  n = 36;
  stx = stem_tip_x();
  htx = head_tip_x();
  hfx = head_face_x();
  soy = stem_outer_y();
  siy = stem_inner_y();
  hoy = head_outer_y();
  hiy = head_inner_y();

  module profile() {
    polygon(concat(
      [for (i = [0:n])
        let(a = -amax + 2 * amax * i / n)
          [cx - ri * cos(a), ri * sin(a)]],
      // Top T. Inner bridge lands on the stem, then the head, then back
      // out to the stem tip where the outer bridge leaves.
      [
        [stx, -siy + bag_z_extra],
        [htx, -siy + bag_z_extra],
        [htx, -hiy + bag_z_extra],
        [hfx, -hiy + bag_z_extra],
        [hfx, -hoy + bag_z_extra],
        [htx, -hoy + bag_z_extra],
        [htx, -soy + bag_z_extra],
        [stx, -soy + bag_z_extra]
      ],
      [for (i = [0:n])
        let(a = amax - 2 * amax * i / n)
          [cx - ro * cos(a), ro * sin(a)]],
      [
        [stx, soy],
        [htx, soy],
        [htx, hoy],
        [hfx, hoy],
        [hfx, hiy],
        [htx, hiy],
        [htx, siy],
        [stx, siy]
      ]
    ));
  }

  // Quarter-circles on the upright edges. The flats run the full door,
  // so the arc and the T are only rounded at the four corners.
  y_lo = hoy - 1;
  y_hi = -hoy + bag_z_extra + 1;
  module ends() {
    hull() {
      translate([door_crown_x() + r, -half + r]) circle(r = r);
      translate([hfx - r, -half + r]) circle(r = r);
      translate([door_crown_x() + r,  half - r]) circle(r = r);
      translate([hfx - r,  half - r]) circle(r = r);
    }
  }

  difference() {
    intersection() {
      translate([0, 0, -half])
        linear_extrude(door_w, convexity = 6)
          profile();
      // 2D Y of ends() is the door's Z. Extrude through both T's, then stand it up.
      // The top T is higher than the bottom one by the headroom.
      translate([0, (y_lo + y_hi) / 2, 0])
        rotate([90, 0, 0])
          linear_extrude(y_hi - y_lo, center = true, convexity = 4)
            ends();
    }
    door_arrow();
    // The stop wall fills the track on -Z (world -X). Cut the T back by
    // the wall thickness so the plate can sit flush with both sides.
    translate([stx - 0.2, hoy - 0.2, -half - 1])
      cube([hfx - stx + 0.4, head_t + 0.4, bag_skin + 1]);
    translate([stx - 0.2, -hiy + bag_z_extra - 0.2, -half - 1])
      cube([hfx - stx + 0.4, head_t + 0.4, bag_skin + 1]);
  }
}

// One long edge on the bed. Height is the door's Y, so each layer is a
// full slice of the T and the head does not overhang. The crown is the
// outer face.
module bag_door_bed() {
  translate([-door_crown_x(), door_w / 2, -head_outer_y() + bag_z_extra])
    rotate([-90, 0, 0])
      bag_door();
}

module pin() {
  head_d = pin_d + 6;
  head_h = 3;

  difference() {
    union() {
      cylinder(h=pin_length, d=pin_d);
      cylinder(h=head_h, d=head_d);
      // Low dome on the outside of the head. Sunk slightly so it fuses.
      // The shoulder at the shaft stays flat.
      translate([0, 0, 0.4])
        scale([1, 1, 2.4 / (head_d / 2)])
          sphere(d = head_d);
    }
    
    translate([0, 0, pin_length - groove_pos])
    rotate_extrude()
    translate([pin_d/2 - groove_depth, -groove_width/2])
    square([groove_depth + 1, groove_width]);
  }
}

module c_clamp() {
  import("c-clip.stl");
}

// Outer silhouette of the filter tube at the clamp section. The cut is a
// thin wall; hull drops the bore and keeps the rounded-rect outside.
module filter_outline() {
  hull()
  projection(cut = true)
  translate([0, 0, -filter_clamp_z * parts_scale])
  scale(parts_scale)
  import("cat-scoop-filter.stl");
}

module filter_inner() {
  offset(delta = ring_clearance)
    filter_outline();
}

module filter_band() {
  difference() {
    offset(delta = ring_clearance + ring_wall)
      filter_outline();
    filter_inner();
  }
}

// Patch of the back wall, hulled out to the dowel boss. The bore stays
// outside the opening; handle_ring_2d trims anything the hull pulls across.
module handle_boss_2d() {
  hull() {
    intersection() {
      filter_band();
      translate([-28, dowel_y - 6])
        square([56, 36]);
    }
    translate([0, dowel_y])
      circle(d = boss_od);
  }
}

module handle_ring_2d() {
  difference() {
    union() {
      filter_band();
      handle_boss_2d();
    }
    filter_inner();
  }
}

// Outer silhouette of the enlarged filter at an unscaled z.
module socket_section(z) {
  hull()
  projection(cut = true)
  translate([0, 0, -z * parts_scale])
  scale([parts_scale * filter_fit, parts_scale * filter_fit, parts_scale])
  import("cat-scoop-filter.stl");
}

// Band of the collar at one section. outside is how far it stands off the wall.
module collar_ring(z, outside) {
  difference() {
    if (outside > 0.05)
      offset(delta = outside) socket_section(z);
    else
      socket_section(z);
    offset(delta = -collar_in) socket_section(z);
  }
}

// Flange, tube, and a fairing so the band meets the filter wall.
module collar_skin() {
  translate([0, 0, collar_z0])
    linear_extrude(flange_top_z - collar_z0 + 2, convexity = 8)
      collar_ring(-69, collar_out);

  // Starts inside the flange band so the shoulder stays one solid.
  translate([0, 0, flange_top_z - 1])
    linear_extrude(collar_z1 - taper_h - (flange_top_z - 1) + 0.4, convexity = 8)
      collar_ring(-67.5, collar_out);

  steps = 28;
  for (i = [0:steps]) {
    t = i / steps;
    translate([0, 0, collar_z1 - taper_h + t * taper_h])
      linear_extrude(i == steps ? 0.5 : taper_h / steps + 0.3, convexity = 8)
        collar_ring(-40, collar_out * (1 - t));
  }
}

// Boss, stem, and lugs in plan. The stem narrows past the screw, then
// widens into the basket. The lugs stay proud of the stem so the pocket
// opens on a flat face. Corners are rounded.
module clamp_outline() {
  x_knob = unit_gap / 2;             // inner face of the +X knob lug
  x_nut  = -unit_gap / 2 - lug_t;    // outer face of the -X nut lug
  collar_y = -50;                    // stop outside the basket bore
  neck_w = 30;
  shoulder_w = 62;
  shoulder_d = 9;
  // The hull anchor stays on the shoulder. It does not enter the bore
  // when the lugs have moved up against it.
  neck_y = min(unit_lug_y1, collar_y - 2);
  offset(r = -clamp_round)
    offset(r = clamp_round)
      union() {
        hull() {
          translate([0, handle_y])
            circle(d = head_boss_od);
          translate([-neck_w / 2, neck_y])
            square([neck_w, 2]);
        }
        hull() {
          translate([-neck_w / 2, neck_y])
            square([neck_w, 2]);
          translate([-shoulder_w / 2, collar_y - shoulder_d])
            square([shoulder_w, shoulder_d]);
        }
        translate([x_knob, unit_lug_y0])
          square([lug_t, unit_lug_y1 - unit_lug_y0]);
        translate([x_nut, unit_lug_y0])
          square([lug_t, unit_lug_y1 - unit_lug_y0]);
      }
}

// Filter, body clamp, and dowel boss as one piece. Print flange-down.
module filter_unit() {
  z0 = filter_z_min;
  x_knob = unit_gap / 2 + lug_t;   // outer face of the knob lug
  x_nut  = -unit_gap / 2 - lug_t;  // outer face of the nut lug

  difference() {
    union() {
      filter();

      collar_skin();

      translate([0, 0, z0])
        clamp_stem();
    }

    // Kerf from behind the boss, through the bore and the lugs, and
    // through the back wall of the basket.
    translate([-unit_gap / 2, handle_y - head_boss_od / 2 - 1, z0 - 1])
      cube([unit_gap, -28 - (handle_y - head_boss_od / 2 - 1), collar_h + 1.6]);

    translate([0, handle_y, z0 - 1])
      cylinder(d = dowel_clamp_d, h = collar_h + 2);
    translate([0, handle_y, z0 - 0.01])
      cylinder(d1 = dowel_clamp_d + 2.4, d2 = dowel_clamp_d, h = 1.6);
    translate([0, handle_y, z0 + collar_h - 1.5])
      cylinder(d1 = dowel_clamp_d, d2 = dowel_clamp_d + 2.4, h = 1.6);

    translate([x_nut - 2, unit_y_bolt, unit_bolt_z])
      rotate([0, 90, 0])
        cylinder(d = unit_bolt_d, h = (x_knob + 2) - (x_nut - 2));

    // Nut pocket opens on the -X face. Flat of the hex faces down.
    translate([x_nut + unit_nut_h, unit_y_bolt, unit_bolt_z])
      rotate([0, -90, 0])
        rotate([0, 0, 30])
          cylinder(d = unit_nut_af / cos(30), h = unit_nut_h + 0.4, $fn = 6);

    // Finger-screw recess. Opens on the +X face, stopping hand_pocket_h
    // into the lug so the head has a shoulder. Continues past the face
    // so the head can turn where it overlaps the stem.
    translate([x_knob + 6, unit_y_bolt, unit_bolt_z])
      rotate([0, -90, 0])
        cylinder(d = hand_pocket_d, h = hand_pocket_h + 6);
  }
}

// Stem stands collar_h tall. The top edge is rounded, same radius all
// the way around the boss, the lugs, and the flare.
module clamp_stem() {
  r = boss_lip;
  steps = 10;
  linear_extrude(collar_h - r + 0.2, convexity = 8)
    clamp_outline();
  for (i = [0:steps]) {
    a = i / steps * 90;
    inset = r * (1 - cos(a));
    translate([0, 0, collar_h - r + r * sin(a)])
      linear_extrude(i == steps ? 0.35 : r / steps + 0.12, convexity = 8)
        offset(delta = -inset)
          clamp_outline();
  }
}

// Flange on the bed, +Z toward the basket rim.
module filter_unit_bed() {
  translate([0, 0, -filter_z_min])
    filter_unit();
}

module handle_ring() {
  // Assigned up here. OpenSCAD hides a variable set inside union() from
  // the rest of the difference.
  lug_x0 = clamp_gap / 2 - 0.6;
  outer_front = filter_half_y + ring_clearance + ring_wall;
  // Pocket overlaps the band by 3mm, and stays 4mm clear of the opening.
  bolt_y = outer_front + hand_pocket_d / 2 - 3;
  lug_y0 = bolt_y - hand_pocket_d / 2 - hand_wall;
  lug_reach = hand_pocket_d + 2 * hand_wall;

  difference() {
    union() {
      linear_extrude(ring_h, convexity = 6)
        union() {
          handle_ring_2d();
          handle_boss_2d();
        }

      // Lugs overlap the front wall; the gap cut opens the clamp slot.
      for (s = [-1, 1])
        translate([s > 0 ? lug_x0 : -lug_x0 - lug_t, lug_y0, 0])
          cube([lug_t, lug_reach, ring_h]);
    }

    translate([0, dowel_y, -1])
      cylinder(d = dowel_hole_d, h = ring_h + 2);
    translate([0, dowel_y, -0.05])
      cylinder(d1 = dowel_hole_d + 2.8, d2 = dowel_hole_d, h = 1.6);
    translate([0, dowel_y, ring_h - 1.55])
      cylinder(d1 = dowel_hole_d, d2 = dowel_hole_d + 2.8, h = 1.6);

    translate([0, dowel_y, ring_h / 2])
      rotate([0, 90, 0])
        cylinder(d = dowel_pin_d, h = boss_od + 10, center = true);

    translate([-clamp_gap / 2, 25, -1])
      cube([clamp_gap, 80, ring_h + 2]);

    translate([-60, bolt_y, ring_h / 2])
      rotate([0, 90, 0])
        cylinder(d = clamp_bolt_d, h = 120);

    // Nut pocket opens on the +X lug face. Flat of the hex faces down.
    translate([lug_x0 + lug_t - clamp_nut_h, bolt_y, ring_h / 2])
      rotate([0, 90, 0])
        rotate([0, 0, 30])
          cylinder(d = clamp_nut_af / cos(30), h = clamp_nut_h + 0.2, $fn = 6);

    // Thumb-screw cylinder. It starts past the outer side of the ring and
    // runs through that wall, stopping hand_pocket_h into the lug so the
    // head still has a shoulder. The small bolt hole continues through.
    side_x = filter_half_x + ring_clearance + ring_wall;
    translate([-side_x - 4, bolt_y, ring_h / 2])
      rotate([0, 90, 0])
        cylinder(d = hand_pocket_d,
          h = (-lug_x0 - lug_t + hand_pocket_h) - (-side_x - 4));
  }
}

// Tower on the bag. The bore stops above the roll cavity. An M4 bolt
// through the upper hole locks the dowel, so the basket stays on the body.
module bag_socket() {
  lip = 2;
  foot = tower_foot;
  // Fillet overlaps the tower wall and the lid so the joint is one solid.
  sink = 0.4;
  difference() {
    union() {
      translate([0, handle_y, socket_z0])
        cylinder(d = boss_od, h = socket_h - lip + 0.3);
      // Full disk up to the lip so it fuses with the tower.
      // The outside top corner is rounded off.
      translate([0, handle_y, socket_top - lip])
        rotate_extrude()
          difference() {
            square([boss_od / 2, lip]);
            translate([boss_od / 2 - lip, 0])
              difference() {
                square([lip + 0.1, lip + 0.1]);
                translate([0, lip])
                  circle(r = lip);
              }
          }
      translate([0, handle_y, bag_top_z - sink])
        rotate_extrude()
          translate([boss_od / 2 - sink, 0])
            difference() {
              square([foot + sink, foot + sink]);
              translate([foot + sink, foot + sink])
                circle(r = foot);
            }
      // Flat seat for the bolt head, on the -X side.
      translate([-boss_od / 2 - 1.2, handle_y, socket_pin_z])
        rotate([0, 90, 0])
          cylinder(d = 12, h = 1.4);
    }

    translate([0, handle_y, dowel_z0])
      cylinder(d = dowel_hole_d, h = socket_depth + 2);
    translate([0, handle_y, socket_top - 1.5])
      cylinder(d1 = dowel_hole_d, d2 = dowel_hole_d + 3, h = 1.6);

    translate([0, handle_y, socket_pin_z])
      rotate([0, 90, 0])
        cylinder(d = dowel_pin_d, h = boss_od + 12, center = true);

    // Nut pocket opens on +X. Flat of the hex faces down.
    translate([boss_od / 2 - m4_pocket, handle_y, socket_pin_z])
      rotate([0, 90, 0])
        rotate([0, 0, 30])
          cylinder(d = m4_nut_af / cos(30), h = m4_pocket + 0.4, $fn = 6);
  }
}

module dowel_cross_hole(z) {
  translate([0, 0, z])
  rotate([0, 90, 0])
    cylinder(d = dowel_lock_d, h = dowel_print_d + 6, center = true);
}

module handle_dowel() {
  difference() {
    union() {
      cylinder(d = dowel_print_d, h = dowel_straight + 0.2);
      translate([0, 0, dowel_straight])
        sphere(d = dowel_print_d);
    }

    translate([0, 0, 1.1])
    rotate_extrude()
      translate([dowel_print_d / 2, 0])
        circle(r = 1.1);

    // Lines up with the bag tower. An M4 bolt here keeps the dowel in the box.
    dowel_cross_hole(socket_pin_z - dowel_z0);
  }
}

module handle_preview() {
  color("burlywood") body();
  color("gainsboro") translate([0, 0, filter_z_shift]) filter_unit();
  color("tan") translate([0, handle_y, dowel_z0]) handle_dowel();
  // Halfway along the width, so the lips show.
  color("steelblue") bag_place() translate([0, 0, door_w / 2]) bag_door();
}

// Unit flange-down, dowel stood beside it. The boss is the back of the
// head. Placed to stay on a 220mm bed.
module handle_plate() {
  translate([90, 155, 0])
    filter_unit_bed();
  translate([200, 30, 0])
    handle_dowel();
}

if (part == "preview") handle_preview();
else if (part == "plate") handle_plate();
else if (part == "body") body();
else if (part == "unit") filter_unit_bed();
else if (part == "ring") handle_ring();
else if (part == "dowel") handle_dowel();
else if (part == "cut") {
  difference() {
    handle_preview();
    translate([-300, -300, -20])
      cube([300, 600, 500]);
  }
}
else if (part == "filter") filter();
else if (part == "pin") {
  pin();
  translate([20, 0, 0])
    c_clamp();
}
else if (part == "door") bag_door_bed();
