// Stackable American Girl bed. Parts print separately and press together.
// The side rail stays 14.5 mm thick, inside the 21 mm post. Each slat is
// longer than the opening and sits in a slot in the middle of that rail,
// with wood above and below so it stays put upside down. A slicer
// dovetail has to land between slots, where the rail is still full.
// The console lists those gaps.
//
// Measured sticks, not including tenons:
//   side rails 462 x 25 tall x 14.5 thick
//   crossbars 195 x 25 tall x 15.5 thick, upper and lower the same
//   slats 195 x 24 wide x 5 thick
//   posts 230 x 21 x 21, all four the same
// Tenons are added on the rails. The 25 mm face is the vertical one.
// The side rail's outer face is flush with the outer face of the post.
// Nothing on the rail crosses the post's inner face. Floor-to-top of each
// bar was not measured. The values below keep the bars off each other's
// height so the tenons can be long.
// Both ends use the same two crossbars.
//
// One bed:
//   4 posts, mirror two of them
//   2 side rails, mirrored. Ends match.
//   2 lower crossbars
//   2 upper crossbars
//   7 slats
// A second bed sits on the first. All four risers match.
// Square pegs drop into the sockets in the tops and the feet.
// Lock each tenon with a snip of 1.75 mm filament through the outer hole.
// If the pin is loose, a dot of glue keeps it. If it will not start, raise pin_d.

/* [Export] */
part = "all"; // [preview:Single bed, bunk:Stacked pair, corner:Head corner, slice:Joint slice, layout:One of each, all:All parts, head_post:Head post, foot_post:Foot post, side_rail:Side rail, lower_rail:Lower crossbar, upper_rail:Upper crossbar, slat:Slat, peg:Stack peg, head_riser:Head riser, foot_riser:Foot riser]

/* [Printer] */
printer_bed = 250;   // shorter of X and Y, mm. Longer parts get a dovetail in the slicer.
printer_z = 250;     // maximum part height

/* [Posts] */
post_size = 21;
head_post_h = 230;
foot_post_h = 230;
corner_r = 0.8;
top_chamfer = 1.4;

/* [Opening] */
// Clear distance between the inner faces of the posts. Tenons are extra.
opening_l = 462;     // head to foot, the side-rail stick
opening_w = 195;     // side to side, the crossbar stick

/* [Side rails] */
rail_w = 14.5;       // thickness, across the bed. Stays inside the post.
rail_h = 25;         // vertical face
rail_top = 108;      // floor to the top of the side rail

/* [Slats] */
slat_w = 24;
slat_t = 5;
slat_count = 7;
slat_fit = 0.4;      // total play in the notch, along the bed and across it
slat_insert = 8;     // how far each slat end enters the side rail

/* [Crossbars] */
// Same bar on the head and the foot, upper and lower. 0 leaves a bar out.
end_rail_h = 25;     // vertical face of both bars
bar_t = 15.5;        // thickness along the bed, both bars
lower_t = bar_t;
upper_t = bar_t;
lower_top = 72;      // floor to the top of the lower bar
upper_top = 150;     // floor to the top of the upper bar

/* [Joints] */
tenon_margin = 1.2;  // wood left around a tenon
tenon_len = 12;      // shortened automatically where the two tenons would meet
fit = 0.25;          // extra gap on each face of a tenon or peg
pin_d = 1.9;         // hole for 1.75 mm filament. 0 leaves the holes out.
pin_cap = 0.8;       // solid left at the inner end of the pin hole

/* [Stack] */
stack_socket = 8;    // square socket in the top and the bottom of every post
stack_depth = 7;
// Air under the upper side rail, above the lower mattress.
bunk_clearance = 300;

/* [Mattress] */
// Used to check fit and to set the bunk gap. Not printed.
mattress_l = 440;
mattress_w = 180;
mattress_t = 20;

/* [Hidden] */
$fn = 24;
eps = 0.02;
back_wall = 1.6;
pocket = 0.4;        // mortise deeper than the tenon so the shoulder can close
pocket_extra = 0.15; // slat pocket deeper than the slat so it seats

// Outer face of the side rail is flush with the outer face of the post.
// inside_step is how much of the post still shows past the slim rail.
side_reveal = 0;
on_post = min(rail_w, max(0, post_size - side_reveal));
inside_step = post_size - side_reveal - rail_w;

rail_z0 = rail_top - rail_h;
side_tenon_w = on_post - 2 * tenon_margin;
side_tenon_h = rail_h - 2 * tenon_margin;
side_z0 = rail_z0 + tenon_margin;
side_z1 = rail_top - tenon_margin;
side_tenon_x1 = side_reveal + on_post - tenon_margin;

lower_reveal = (post_size - lower_t) / 2;
upper_reveal = (post_size - upper_t) / 2;
lower_tenon_t = lower_t - 2 * tenon_margin;
upper_tenon_t = upper_t - 2 * tenon_margin;
end_tenon_h = end_rail_h - 2 * tenon_margin;

// Short tenons stay in their own corner of the post when the rails share a height.
short_end_d = post_size - side_tenon_x1 - fit - pocket;
long_d = min(tenon_len, post_size - back_wall);

function overlaps(a0, a1, b0, b1) = (a1 > b0 + 0.01) && (b1 > a0 + 0.01);
function hits_side(top) = top > 0 && overlaps(side_z0, side_z1, top - end_rail_h, top);
function depth_for(hits, limit) = hits ? min(long_d, max(0, limit)) : long_d;

lower_hits = hits_side(lower_top);
upper_hits = hits_side(upper_top);
lower_d = depth_for(lower_hits, short_end_d);
upper_d = depth_for(upper_hits, short_end_d);

lower_side_lim = post_size - lower_reveal - lower_t + tenon_margin - fit - pocket;
upper_side_lim = post_size - upper_reveal - upper_t + tenon_margin - fit - pocket;
// Head and foot use the same bars, so both ends of the side rail match.
side_d = min(long_d, min(depth_for(lower_hits, lower_side_lim), depth_for(upper_hits, upper_side_lim)));
head_side_d = side_d;
foot_side_d = side_d;

slat_gap = (opening_l - slat_count * slat_w) / (slat_count + 1);
// Distance from the head end of the side-rail body to slat i.
function slat_y(i) = slat_gap + i * (slat_w + slat_gap);
// Notch end walls, one in each rail. The slat is the span between them, minus play.
slat_len = opening_w + 2 * (post_size - side_reveal - rail_w + slat_insert) - slat_fit;
// Closed slot, centered in the rail. Play is split above and below the slat.
slot_h = slat_t + slat_fit;
slot_z = (rail_h - slot_h) / 2;
rail_clear = opening_w + 2 * (post_size - side_reveal - rail_w);

// Solid ledge between pockets. Gap i is the one before slat i; the last is after the last slat.
function gap_start(i) = (i == 0) ? 0 : slat_y(i - 1) + slat_w + slat_fit / 2;
function gap_end(i) = (i == slat_count) ? opening_l : slat_y(i) - slat_fit / 2;
function gap_center(i) = (gap_start(i) + gap_end(i)) / 2;

side_print_l = opening_l + head_side_d + foot_side_d;
// Body stations where one cut leaves both pieces on the printer, with 2 mm spare.
cut_lo = side_print_l - (printer_bed - 2) - head_side_d;
cut_hi = (printer_bed - 2) - head_side_d;
function gap_can_take_cut(i) = (min(gap_end(i), cut_hi) - max(gap_start(i), cut_lo)) > 8;
function some_gap(i) = i > slat_count ? false : (gap_can_take_cut(i) ? true : some_gap(i + 1));
function nearer_gap(target, i, best) =
    abs(gap_center(i) - target) < abs(gap_center(best) - target) ? i : best;
function nearest_gap(target, i, best) =
    i > slat_count ? best : nearest_gap(target, i + 1, nearer_gap(target, i, best));
dovetail_g1 = nearest_gap(opening_l / 3, 0, 0);
dovetail_g2 = nearest_gap(2 * opening_l / 3, 0, 0);
dovetail_c1 = gap_center(dovetail_g1);
dovetail_c2 = gap_center(dovetail_g2);

overall_l = opening_l + 2 * post_size;
overall_w = opening_w + 2 * post_size;

min_joiner = stack_depth * 2 + 2;
target_top = bunk_clearance + rail_h + mattress_t;
raw_top = max(head_post_h, max(foot_post_h, target_top));
hr0 = raw_top - head_post_h;
fr0 = raw_top - foot_post_h;
t1 = (hr0 > 0.01 && hr0 < min_joiner) ? head_post_h + min_joiner : raw_top;
fr1 = t1 - foot_post_h;
t2 = (fr1 > 0.01 && fr1 < min_joiner) ? foot_post_h + min_joiner : t1;
hr2 = t2 - head_post_h;
stack_top = (hr2 > 0.01 && hr2 < min_joiner) ? head_post_h + min_joiner : t2;
head_riser_h = stack_top - head_post_h;
foot_riser_h = stack_top - foot_post_h;

riser_limit = max(printer_z - 10, min_joiner);
function seg_count(h) =
    h < 0.5 ? 0
    : (h <= riser_limit ? 1
        : ((h / ceil(h / riser_limit)) >= min_joiner ? ceil(h / riser_limit) : 1));
function seg_len(h) = h < 0.5 ? 0 : h / seg_count(h);

head_segs = seg_count(head_riser_h);
foot_segs = seg_count(foot_riser_h);
head_seg_l = seg_len(head_riser_h);
foot_seg_l = seg_len(foot_riser_h);
peg_count = 2 * (head_segs + 1) + 2 * (foot_segs + 1);
air_gap = stack_top - rail_h - mattress_t;

module rounded_post(h) {
    r = min(max(corner_r, 0.2), post_size / 4);
    hull()
        for (px = [r, post_size - r], py = [r, post_size - r])
            translate([px, py, 0])
                cylinder(r = r, h = h, $fn = 20);
}

module post_blank(h) {
    c = max(top_chamfer, 0.01);
    intersection() {
        rounded_post(h);
        hull() {
            cube([post_size, post_size, max(h - c, 0.02)]);
            translate([c, c, max(h - c, 0.02)])
                cube([post_size - 2 * c, post_size - 2 * c, min(c, h)]);
        }
    }
}

module stack_sockets(h) {
    inset = (post_size - stack_socket) / 2;
    translate([inset, inset, -eps])
        cube([stack_socket, stack_socket, stack_depth + eps]);
    translate([inset, inset, h - stack_depth])
        cube([stack_socket, stack_socket, stack_depth + eps]);
}

// Local post: outer faces at x=0 and y=0, inner faces at x=post_size and y=post_size.
// Crossbar tenons enter the inner X face. The side-rail tenon enters the inner Y face.
module corner_post(h, side_depth) {
    difference() {
        post_blank(h);
        stack_sockets(h);
        if (lower_top > 0)
            end_mortise(lower_top, lower_t, lower_reveal, lower_tenon_t, lower_d);
        if (upper_top > 0)
            end_mortise(upper_top, upper_t, upper_reveal, upper_tenon_t, upper_d);
        side_mortise(side_depth);
    }
}

module end_mortise(top, thick, reveal, tenon_t, depth) {
    z0 = top - end_rail_h + tenon_margin;
    translate([post_size - depth - pocket, reveal + tenon_margin - fit, z0 - fit])
        cube([depth + pocket + eps, tenon_t + 2 * fit, end_tenon_h + 2 * fit]);
    if (pin_d > 0.4 && depth > pin_d)
        translate([post_size - depth / 2, -1, z0 + end_tenon_h / 2])
            rotate([-90, 0, 0])
                cylinder(h = reveal + tenon_margin + tenon_t - pin_cap + 1, d = pin_d, $fn = 18);
}

module side_mortise(depth) {
    translate([side_reveal + tenon_margin - fit, post_size - depth - pocket, side_z0 - fit])
        cube([side_tenon_w + 2 * fit, depth + pocket + eps, side_tenon_h + 2 * fit]);
    if (pin_d > 0.4 && depth > pin_d)
        translate([-1, post_size - depth / 2, side_z0 + side_tenon_h / 2])
            rotate([0, 90, 0])
                cylinder(h = side_reveal + tenon_margin + side_tenon_w - pin_cap + 1, d = pin_d, $fn = 18);
}

module head_post_local() {
    corner_post(head_post_h, head_side_d);
}

module foot_post_local() {
    corner_post(foot_post_h, foot_side_d);
}

module end_rail_local(depth, thick, tenon_t) {
    difference() {
        union() {
            cube([opening_w, thick, end_rail_h]);
            if (depth > 0.2) {
                translate([-depth, tenon_margin, tenon_margin])
                    cube([depth + eps, tenon_t, end_tenon_h]);
                translate([opening_w - eps, tenon_margin, tenon_margin])
                    cube([depth + eps, tenon_t, end_tenon_h]);
            }
        }
        if (pin_d > 0.4 && depth > pin_d) {
            translate([-depth / 2, -1, tenon_margin + end_tenon_h / 2])
                rotate([-90, 0, 0])
                    cylinder(h = tenon_margin + tenon_t - pin_cap + 1, d = pin_d, $fn = 18);
            translate([opening_w + depth / 2, -1, tenon_margin + end_tenon_h / 2])
                rotate([-90, 0, 0])
                    cylinder(h = tenon_margin + tenon_t - pin_cap + 1, d = pin_d, $fn = 18);
        }
    }
}

module side_rail_local(head_d, foot_d) {
    difference() {
        union() {
            cube([rail_w, opening_l, rail_h]);
            if (head_d > 0.2)
                translate([tenon_margin, -head_d, tenon_margin])
                    cube([side_tenon_w, head_d + eps, side_tenon_h]);
            if (foot_d > 0.2)
                translate([tenon_margin, opening_l - eps, tenon_margin])
                    cube([side_tenon_w, foot_d + eps, side_tenon_h]);
        }
        // Slot in the middle of the inner face. Wood above and below
        // keeps the slat in when the bed is turned over. The outer wall
        // stops it across the bed. The rail between slots stops it along
        // the bed. Push the rails onto the slats before pinning the tenons.
        if (slat_insert > 0.4 && slat_insert < rail_w - 0.4)
            for (i = [0:slat_count - 1])
                translate([
                    rail_w - slat_insert,
                    slat_y(i) - slat_fit / 2,
                    slot_z
                ])
                    cube([slat_insert + 1, slat_w + slat_fit, slot_h]);
        if (pin_d > 0.4) {
            if (head_d > pin_d)
                translate([-1, -head_d / 2, tenon_margin + side_tenon_h / 2])
                    rotate([0, 90, 0])
                        cylinder(h = tenon_margin + side_tenon_w - pin_cap + 1, d = pin_d, $fn = 18);
            if (foot_d > pin_d)
                translate([-1, opening_l + foot_d / 2, tenon_margin + side_tenon_h / 2])
                    rotate([0, 90, 0])
                        cylinder(h = tenon_margin + side_tenon_w - pin_cap + 1, d = pin_d, $fn = 18);
        }
        // Flat on the tip of the head tenon, used only when the two ends differ.
        if (abs(head_d - foot_d) > 0.2 && head_d > 3)
            translate([
                tenon_margin - eps,
                -head_d - eps,
                tenon_margin + side_tenon_h - 1.2
            ])
                cube([min(3, side_tenon_w), min(1.2, head_d / 3), 1.2 + eps]);
    }
}

module slat_local() {
    cube([slat_len, slat_w, slat_t]);
}

module peg_local() {
    s = stack_socket - 2 * fit;
    h = stack_depth * 2 - 0.4;
    translate([-s / 2, -s / 2, -h / 2])
        cube([s, s, h]);
}

module riser_local(h) {
    difference() {
        rounded_post(h);
        stack_sockets(h);
    }
}

// Print orientation. Pins run up so the holes need no support.
// Side rail and crossbars lie on their outer face.
module side_rail_print() {
    translate([rail_h, head_side_d, 0])
        rotate([0, -90, 0])
            side_rail_local(head_side_d, foot_side_d);
}

module end_rail_print(depth, thick, tenon_t) {
    translate([depth, end_rail_h, 0])
        rotate([90, 0, 0])
            end_rail_local(depth, thick, tenon_t);
}

module peg_print() {
    s = stack_socket - 2 * fit;
    h = stack_depth * 2 - 0.4;
    translate([s / 2, s / 2, h / 2])
        peg_local();
}

module place_head_posts() {
    translate([-opening_w / 2 - post_size, -opening_l / 2 - post_size, 0])
        head_post_local();
    mirror([1, 0, 0])
        translate([-opening_w / 2 - post_size, -opening_l / 2 - post_size, 0])
            head_post_local();
}

module place_foot_posts() {
    translate([-opening_w / 2, opening_l / 2, 0])
        mirror([0, 1, 0])
            translate([-post_size, -post_size, 0])
                foot_post_local();
    mirror([1, 0, 0])
        translate([-opening_w / 2, opening_l / 2, 0])
            mirror([0, 1, 0])
                translate([-post_size, -post_size, 0])
                    foot_post_local();
}

module place_end_rail(top, depth, thick, reveal, tenon_t, at_foot = false) {
    if (top > 0) {
        z = top - end_rail_h;
        if (at_foot)
            translate([-opening_w / 2, opening_l / 2 + post_size - reveal, z])
                mirror([0, 1, 0])
                    end_rail_local(depth, thick, tenon_t);
        else
            translate([-opening_w / 2, -opening_l / 2 - post_size + reveal, z])
                end_rail_local(depth, thick, tenon_t);
    }
}

module place_crossbars() {
    place_end_rail(lower_top, lower_d, lower_t, lower_reveal, lower_tenon_t);
    place_end_rail(upper_top, upper_d, upper_t, upper_reveal, upper_tenon_t);
    place_end_rail(lower_top, lower_d, lower_t, lower_reveal, lower_tenon_t, true);
    place_end_rail(upper_top, upper_d, upper_t, upper_reveal, upper_tenon_t, true);
}

module place_side_rails() {
    translate([-opening_w / 2 - post_size + side_reveal, -opening_l / 2, rail_z0])
        side_rail_local(head_side_d, foot_side_d);
    mirror([1, 0, 0])
        translate([-opening_w / 2 - post_size + side_reveal, -opening_l / 2, rail_z0])
            side_rail_local(head_side_d, foot_side_d);
}

module place_slats() {
    x0 = -opening_w / 2 - post_size + side_reveal + rail_w - slat_insert + slat_fit / 2;
    for (i = [0:slat_count - 1])
        translate([x0, -opening_l / 2 + slat_y(i), rail_z0 + (rail_h - slat_t) / 2])
            slat_local();
}

module bed() {
    color("#c4893a") {
        place_head_posts();
        place_foot_posts();
    }
    color("#d7a45a") {
        place_crossbars();
        place_side_rails();
    }
    color("#e6bc74")
        place_slats();
}

module peg_at(px, py, pz) {
    color("#6b4423")
        translate([px, py, pz])
            peg_local();
}

module corner_columns(post_h, riser_h, seg_l, n, px, py) {
    if (n < 1) {
        peg_at(px, py, post_h);
    } else {
        for (i = [0:n - 1]) {
            peg_at(px, py, post_h + i * seg_l);
            color("#b9834a")
                translate([px - post_size / 2, py - post_size / 2, post_h + i * seg_l])
                    riser_local(seg_l);
        }
        peg_at(px, py, post_h + n * seg_l);
    }
}

module bunk() {
    bed();
    hx = opening_w / 2 + post_size / 2;
    hy = opening_l / 2 + post_size / 2;
    corner_columns(head_post_h, head_riser_h, head_seg_l, head_segs, -hx, -hy);
    corner_columns(head_post_h, head_riser_h, head_seg_l, head_segs, hx, -hy);
    corner_columns(foot_post_h, foot_riser_h, foot_seg_l, foot_segs, -hx, hy);
    corner_columns(foot_post_h, foot_riser_h, foot_seg_l, foot_segs, hx, hy);
    translate([0, 0, stack_top])
        bed();
}

module post_copy(at_foot, mirrored) {
    if (mirrored)
        translate([post_size, 0, 0])
            mirror([1, 0, 0])
                if (at_foot)
                    foot_post_local();
                else
                    head_post_local();
    else if (at_foot)
        foot_post_local();
    else
        head_post_local();
}

// Every printed part, in print orientation, with a gap so they stay separate.
module all_parts() {
    gap = 12;
    y_rails = post_size + gap;
    y_lower = y_rails + side_print_l + gap;
    y_upper = y_lower + (lower_top > 0 ? end_rail_h + gap : 0);
    y_slats = y_upper + (upper_top > 0 ? end_rail_h + gap : 0);
    slat_rows = slat_count * slat_w + max(slat_count - 1, 0) * gap;
    y_pegs = y_slats + slat_rows + gap;
    peg_s = stack_socket - 2 * fit;
    y_risers = y_pegs + (peg_count > 0 ? peg_s + gap : 0);

    color("#c4893a") {
        translate([0 * (post_size + gap), 0, 0]) post_copy(false, false);
        translate([1 * (post_size + gap), 0, 0]) post_copy(false, true);
        translate([2 * (post_size + gap), 0, 0]) post_copy(true, false);
        translate([3 * (post_size + gap), 0, 0]) post_copy(true, true);
    }
    color("#d7a45a") {
        translate([0, y_rails, 0])
            side_rail_print();
        translate([rail_h + gap, y_rails, 0])
            translate([rail_h, 0, 0])
                mirror([1, 0, 0])
                    side_rail_print();
        if (lower_top > 0)
            for (i = [0:1])
                translate([i * (opening_w + 2 * lower_d + gap), y_lower, 0])
                    end_rail_print(lower_d, lower_t, lower_tenon_t);
        if (upper_top > 0)
            for (i = [0:1])
                translate([i * (opening_w + 2 * upper_d + gap), y_upper, 0])
                    end_rail_print(upper_d, upper_t, upper_tenon_t);
    }
    color("#e6bc74")
        for (i = [0:slat_count - 1])
            translate([0, y_slats + i * (slat_w + gap), 0])
                slat_local();
    color("#6b4423")
        for (i = [0:peg_count - 1])
            translate([i * (peg_s + gap), y_pegs, 0])
                peg_print();
    color("#b9834a") {
        for (i = [0:2 * head_segs - 1])
            translate([i * (post_size + gap), y_risers, 0])
                riser_local(head_seg_l);
        for (i = [0:2 * foot_segs - 1])
            translate([(2 * head_segs + i) * (post_size + gap), y_risers, 0])
                riser_local(foot_seg_l);
    }
}

module layout() {
    head_post_local();
    translate([post_size + 12, 0, 0])
        foot_post_local();
    translate([2 * (post_size + 12), 0, 0])
        peg_print();
    if (head_seg_l > 0.5)
        translate([2 * (post_size + 12) + 24, 0, 0])
            riser_local(head_seg_l);
    if (foot_seg_l > 0.5)
        translate([3 * (post_size + 12) + 24, 0, 0])
            riser_local(foot_seg_l);
    translate([0, post_size + 16, 0])
        end_rail_print(lower_d, lower_t, lower_tenon_t);
    translate([0, post_size + end_rail_h + 32, 0])
        end_rail_print(upper_d, upper_t, upper_tenon_t);
    translate([0, post_size + 2 * end_rail_h + 52, 0])
        slat_local();
    translate([0, post_size + 2 * end_rail_h + slat_w + 70, 0])
        side_rail_print();
}

echo(str("Bed ", overall_l, " x ", overall_w, " mm. Posts ", post_size, " square, head ", head_post_h, ", foot ", foot_post_h, "."));
echo(str("Side rail prints ", side_print_l, " mm. Body ", opening_l, " plus tenons ", head_side_d, " / ", foot_side_d, "."));
echo(str("Lower bar prints ", opening_w + 2 * lower_d, " mm. Body ", opening_w, " plus tenons ", lower_d, "."));
echo(str("Upper bar prints ", opening_w + 2 * upper_d, " mm. Body ", opening_w, " plus tenons ", upper_d, "."));
echo(str("Slat ", slat_len, " x ", slat_w, " x ", slat_t, " mm, ", slat_count, " of them. Gap ", slat_gap, " mm. Each end enters the rail ", slat_insert, " mm. Play ", slat_fit, " mm. Slot is centered, ", slot_z, " mm of rail above and below."));
echo(str("Crossbars are both ", bar_t, " x ", end_rail_h, " mm."));
echo(str("Side tenon ", side_tenon_w, " x ", side_tenon_h, " x ", side_d, " mm. Rail is ", rail_w, " mm, post is ", post_size, " mm. ", inside_step, " mm of post shows inside the rail."));
echo(str("Bars from the floor: lower ", lower_top, ", side rail ", rail_top, ", upper ", upper_top, "."));
echo(str("Bunk tops at ", stack_top, " mm. Air under the upper rail ", air_gap, " mm."));
echo(str("Head riser ", head_segs, " x ", head_seg_l, " mm. Foot riser ", foot_segs, " x ", foot_seg_l, " mm. Pegs ", peg_count, "."));
echo(str("All parts: 4 posts, 2 side rails, ",
    lower_top > 0 ? 2 : 0, " lower, ", upper_top > 0 ? 2 : 0, " upper, ",
    slat_count, " slats, ", 2 * head_segs + 2 * foot_segs, " risers, ", peg_count, " pegs."));
echo(str("Solid gaps along the side-rail body, where a dovetail can go:"));
for (i = [0:slat_count])
    echo(str("  ", gap_start(i), " to ", gap_end(i), " mm"));
if (some_gap(0))
    echo(str("A single dovetail fits between ", cut_lo, " and ", cut_hi, " mm along the body."));
else
    echo(str("No solid gap falls between ", cut_lo, " and ", cut_hi, " mm, so one dovetail leaves a piece longer than the ", printer_bed, " mm bed."));
if (abs(dovetail_c2 - dovetail_c1) > 20)
    echo(str("Two dovetails: cut at ", dovetail_c1, " mm and ", dovetail_c2, " mm along the body. Pieces ",
        head_side_d + dovetail_c1, ", ", dovetail_c2 - dovetail_c1, ", and ",
        foot_side_d + opening_l - dovetail_c2, " mm."));

if (abs(head_post_h - foot_post_h) < 0.05 && abs(head_side_d - foot_side_d) < 0.05)
    echo("All four posts match. Print 4 and mirror two.");
if (abs(head_riser_h - foot_riser_h) < 0.05)
    echo("All four risers match.");
if (abs(head_side_d - foot_side_d) >= 0.05)
    echo("Side rail has a head end. The notched tenon goes at the head.");
if (mattress_l > opening_l - 1)
    echo("WARNING: mattress is longer than the opening.");
if (mattress_w > rail_clear - 1)
    echo("WARNING: mattress is wider than the gap between the side rails.");
if (side_tenon_w < 4 || side_tenon_h < 4)
    echo("WARNING: side tenon is under 4 mm. Raise the rail or the post.");
if (lower_d < 4 || upper_d < 4 || side_d < 4)
    echo("WARNING: a tenon is under 4 mm. Separate the bar heights or raise post_size.");
if (side_tenon_h < pin_d + 2 || end_tenon_h < pin_d + 2)
    echo("WARNING: a tenon is too small for the pin.");
if (lower_t + 1 > post_size || upper_t + 1 > post_size)
    echo("WARNING: a crossbar is thicker than the post.");
if (lower_top > 0 && upper_top > 0 &&
    overlaps(lower_top - end_rail_h, lower_top, upper_top - end_rail_h, upper_top))
    echo("WARNING: the two crossbars overlap.");
if (opening_l + head_side_d + foot_side_d > printer_bed)
    echo(str("Side rail is longer than the ", printer_bed, " mm bed. Dovetail it in the slicer."));
if (slat_len > printer_bed)
    echo(str("Slats are longer than the ", printer_bed, " mm bed. Dovetail them in the slicer."));
if ((head_riser_h > printer_z - 5 && head_segs < 2) || (foot_riser_h > printer_z - 5 && foot_segs < 2))
    echo("WARNING: a riser is taller than the printer and could not be split.");
if (slat_gap < 2)
    echo("WARNING: slats are wider than the opening.");
if (rail_w > post_size - side_reveal + 0.1)
    echo("WARNING: the side rail is wider than the post.");
if (slat_insert < 4)
    echo("WARNING: slat ends enter the rail by less than 4 mm.");
if (rail_w - slat_insert < 3)
    echo("WARNING: the wood outside the slat slot is under 3 mm.");
if (slot_z < 3)
    echo("WARNING: the wood above and below the slat slot is under 3 mm.");

if (part == "preview")
    bed();
else if (part == "bunk")
    bunk();
else if (part == "corner")
    intersection() {
        bed();
        translate([-opening_w / 2 - post_size - 8, -opening_l / 2 - post_size - 8, -1])
            cube([post_size + 110, post_size + 160, head_post_h + 2]);
    }
else if (part == "slice")
    intersection() {
        bed();
        translate([-opening_w / 2 - post_size - 4, -opening_l / 2 - head_side_d / 2 - 3, -1])
            cube([post_size + side_reveal + rail_w + 20, 6, head_post_h + 2]);
    }
else if (part == "layout")
    layout();
else if (part == "all")
    all_parts();
else if (part == "head_post")
    head_post_local();
else if (part == "foot_post")
    foot_post_local();
else if (part == "side_rail")
    side_rail_print();
else if (part == "lower_rail")
    end_rail_print(lower_d, lower_t, lower_tenon_t);
else if (part == "upper_rail")
    end_rail_print(upper_d, upper_t, upper_tenon_t);
else if (part == "slat")
    slat_local();
else if (part == "peg")
    peg_print();
else if (part == "head_riser")
    riser_local(head_seg_l);
else if (part == "foot_riser")
    riser_local(foot_seg_l);
