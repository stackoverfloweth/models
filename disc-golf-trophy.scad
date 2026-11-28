// Disc golf trophy — base and basket print separately. No supports.
// The basket plugs into a socket in the base. Its STL is tray-down, peg up.
//
// Base, one raised band:
//   1. Print the plinth in the main color (black reads well).
//   2. Swap to the accent color at the first echoed Z (award line).
//   3. Swap back to the body color when that band ends.
// The basket is its own print, one color. The crown is engraved into the flat
// top face, which sits on the bed. The cage narrows up toward the peg.
//
// The award line and the player name wrap on spaces. Put \n in either
// string to break it yourself. The name sits on the back of the same band.
// The frame around that band is the phrase below, repeated in small type,
// with a solid rule along the top of the letters and another along the bottom.
// Open the console (or export) to see the wrapped lines and swap heights.
//
// Name changes skip the basket. Export part "base" once (disc-golf-trophy-base.stl).
// After that, set part to "letters" and export only the title and player name.
// The letter file is the title and the player name extruded from the bed up
// to the top of the accent band. Center it with the base. The part inside
// the base occupies the same plastic. The top 0.8 mm stands above the plinth.
// Export part "basket" for the cage (disc-golf-trophy-basket.stl). The long
// pole is on the basket. Center the peg in the socket. The foot sits on the
// washer. A drop of glue is enough.

/* [Text] */
league_text = "";                   // crown, two centered lines
award_text = "Player of the Year";  // front of the base
player_name = "James\nJohns";                 // back of the base, opposite the award
border_text = " KING 2026 ";                  // repeats in place of the base frame
border_size = 2.0;                            // mm. The frame it replaces was 2.2 wide.
award_line_em = 6.4;                        // wrap target; lower it for more lines
award_size_override = 0;                    // 0 = fit the plaque. Or a size in mm.
league_size_override = 0;                   // 0 = fit the crown. Or a size in mm.

/* [Export] */
part = "letters"; // [all:Assembled preview, base:Lower base with socket, basket:Basket peg up, letters:Title and name only]

/* [Printer] */
layer_height = 0.20;
accent_layers = 4;                          // raised band thickness, in layers
$fn = 180;

/* [Hidden] */
accent_h = layer_height * accent_layers;
fuse = 0.06;   // bury accent bands into the body so the mesh is one solid
trophy_font = "Arial:style=Bold";
line_spacing = 1.15;
em_safety = 1.12;   // fudge so rendered glyphs stay inside the frames

// Plinth. Three rounded-square tiers, sizes are the flat-to-flat width.
// Front of the trophy is -Y: the award line faces that way.
// The player name faces +Y, turned so it reads from that side.
tier0_w = 122;
tier0_h = 3.2;
tier0_r = 18;
tier1_w = 110;
tier1_h = 3.8;
tier1_r = 16;
tier2_w = 98;
tier2_h = 4.8;
tier2_r = 13;
plinth_top = tier0_h + tier1_h + tier2_h;

// Award band sits on the top tier. The stem collar shares this band,
// so the swap colors the lettering, the frame, and a washer under the pole.
ring_inset = 2.4;
ring_w = 2.2;
collar_r = 10;
// The 12 mm pole stays. It is part of the basket now, and a peg on its end
// goes into the socket. The peg is the extra length, so once it is in the
// recess the trophy stands at the old height.
stem_r = 6;
peg_r = 6.5;
hole_r = peg_r + 0.30;      // 0.6 mm across. Printed holes come out tight.
socket_depth = 9.2;         // from the top of the washer. Floor stays ~3.4 mm
peg_len = socket_depth - 0.7;
// Foot at the washer, wider than the hole, so the pole cannot drop in.
// It narrows to the pole at 35°. Printed peg-up, that is a 35° overhang.
seat_r = 9.0;

// Championship basket from the size chart, scaled off the tray (G = 28").
// Heights stay in that proportion. The cage opens upward: the tray and
// the crown are on top, and the chains narrow down onto the pole.
pdga_tray = 28;
pdga_top = 18;
pdga_chain = 18;
pdga_band = 4;
pdga_tray_h = 10;
pdga_pole = 20;
basket_d = 76;
pdga_scale = basket_d / pdga_tray;

basket_h = pdga_tray_h * pdga_scale;
chain_h = pdga_chain * pdga_scale;
band_h = pdga_band * pdga_scale;
basket_r = basket_d / 2;
top_r = pdga_top / 2 * pdga_scale;

// The cage opens upward on the trophy: narrow on the peg, wide tray at the crown.
// Printed tray-down, that flare narrows as the layers climb.
shell_wall = 3.6;
shell_r_bot = top_r;
shell_r_in_bot = shell_r_bot - shell_wall;
shell_r_top = basket_r;
shell_r_in_top = shell_r_top - shell_wall;

chain_count = 12;
notch_count = 12;
// Tangential gap as a fraction of radius, so the ribs stay thick as the cage narrows.
chain_gap_r = 0.30;
// Slots taper shut at both ends. Printed tray-down, the tray end is on the
// bed and the band end closes on a slope, so neither end is a flat bridge.
chain_ramp = 8;
chain_z0 = 0.6;
chain_z_close = chain_h - 0.6;

// 35° from vertical. One cone takes the pole out to the narrow band.
// Another, inside the chains, carries the wide lid.
cone_slope = tan(35);
seat_h = (seat_r - stem_r) / cone_slope;
pole_h = pdga_pole * pdga_scale;
// Washer to the band. The old pole, plus the crown thickness the groove
// replaced, so the tray top lands on the old overall height.
rise = pole_h + accent_h;
cone_h = (shell_r_bot - stem_r) / cone_slope;
cone_z0 = chain_h - (shell_r_in_top - stem_r) / cone_slope;

// Crown is a groove in the tray face (that face sits on the bed).
crown_ring_inset = 1.8;
crown_ring_w = 1.15;
crown_engrave = 0.60;

// ----- text measurement (Arial Bold advance widths, em) -----
_glyph = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789 &'-.,!?:/";
_advance = [
    0.722, 0.722, 0.722, 0.722, 0.667, 0.611, 0.778, 0.722, 0.278, 0.556,
    0.722, 0.611, 0.833, 0.722, 0.778, 0.667, 0.778, 0.722, 0.667, 0.611,
    0.722, 0.667, 0.944, 0.667, 0.667, 0.611,
    0.556, 0.611, 0.556, 0.611, 0.556, 0.333, 0.611, 0.611, 0.278, 0.278,
    0.556, 0.278, 0.889, 0.611, 0.611, 0.611, 0.611, 0.389, 0.556, 0.333,
    0.611, 0.556, 0.778, 0.556, 0.556, 0.500,
    0.556, 0.556, 0.556, 0.556, 0.556, 0.556, 0.556, 0.556, 0.556, 0.556,
    0.278, 0.722, 0.238, 0.333, 0.278, 0.278, 0.333, 0.611, 0.333, 0.278
];

function glyph_em(c, i = 0) =
    i >= len(_glyph) ? 0.72 :
    _glyph[i] == c ? _advance[i] :
    glyph_em(c, i + 1);

function str_em(s, i = 0) =
    i >= len(s) ? 0 : glyph_em(s[i]) + str_em(s, i + 1);

function has_char(s, ch, i = 0) =
    i >= len(s) ? false :
    s[i] == ch ? true :
    has_char(s, ch, i + 1);

function split_on(s, ch, i = 0, buf = "") =
    i >= len(s) ? [buf] :
    s[i] == ch ? concat([buf], split_on(s, ch, i + 1, "")) :
    split_on(s, ch, i + 1, str(buf, s[i]));

function split_words(s, i = 0, buf = "", acc = []) =
    i >= len(s) ? (buf == "" ? acc : concat(acc, [buf])) :
    s[i] == " " ?
        (buf == "" ? split_words(s, i + 1, "", acc)
                   : split_words(s, i + 1, "", concat(acc, [buf]))) :
    split_words(s, i + 1, str(buf, s[i]), acc);

function strip_empty(lines, i = 0, acc = []) =
    i >= len(lines) ? acc :
    lines[i] == "" ? strip_empty(lines, i + 1, acc) :
    strip_empty(lines, i + 1, concat(acc, [lines[i]]));

// A word longer than max_em stays on its own line; the fitter shrinks it.
function wrap_words(words, max_em, i = 0, cur = "", lines = []) =
    i >= len(words) ? (cur == "" ? lines : concat(lines, [cur])) :
    let(next = cur == "" ? words[i] : str(cur, " ", words[i]))
    (str_em(next) <= max_em || cur == "")
        ? wrap_words(words, max_em, i + 1, next, lines)
        : wrap_words(words, max_em, i, "", concat(lines, [cur]));

function max_em(lines, i = 0, m = 0) =
    i >= len(lines) ? m :
    max_em(lines, i + 1, max(m, str_em(lines[i])));

function cum_em(s, n, i = 0) =
    i >= n ? 0 : glyph_em(s[i]) + cum_em(s, n, i + 1);

function wrap_s(s, perim) =
    let(m = s - perim * floor(s / perim))
    m < 0 ? m + perim : m;

// Point and travel angle on the frame centerline. s = 0 is the middle
// of the front edge. Travel is CCW, so the front reads left to right.
function border_arc(cx, cy, ang) =
    [cx + border_cr * cos(ang), cy + border_cr * sin(ang), ang + 90];

function border_pose(s) =
    let(
        u = wrap_s(s, border_perim),
        a = border_straight / 2,
        c = border_corner,
        st = border_straight,
        cx = border_hw - border_cr
    )
    u < a ? [u, -border_hw, 0] :
    u < a + c ? border_arc(cx, -cx, -90 + (u - a) / c * 90) :
    u < a + c + st ? [border_hw, -cx + (u - a - c), 90] :
    u < a + 2 * c + st ? border_arc(cx, cx, (u - a - c - st) / c * 90) :
    u < a + 2 * c + 2 * st ? [cx - (u - a - 2 * c - st), border_hw, 180] :
    u < a + 3 * c + 2 * st ? border_arc(-cx, cx, 90 + (u - a - 2 * c - 2 * st) / c * 90) :
    u < a + 3 * c + 3 * st ? [-border_hw, cx - (u - a - 3 * c - 2 * st), 270] :
    u < a + 4 * c + 3 * st ? border_arc(-cx, -cx, 180 + (u - a - 3 * c - 3 * st) / c * 90) :
    [-cx + (u - a - 4 * c - 3 * st), -border_hw, 0];

function layout_lines(s) =
    s == "" ? [] :
    has_char(s, "\n") ? strip_empty(split_on(s, "\n")) :
    wrap_words(split_words(s), award_line_em);

// ----- award plaque fit -----
// Usable plaque is the top tier, inside the frame, in front of the stem collar.
plaque_inner = tier2_w / 2 - ring_inset - ring_w;
text_side_margin = 3.2;
text_width_limit = (plaque_inner - text_side_margin) * 2;
y_text_inner = -(collar_r + 2.6);                 // toward the pole (less negative)
y_text_outer = -(plaque_inner - 2.0);             // toward the front frame
text_band_h = y_text_inner - y_text_outer;

award_lines = layout_lines(award_text);
award_n = len(award_lines);
award_wide = award_n == 0 ? 1 : max(max_em(award_lines), 0.01);
award_size_fit = award_n == 0 ? 0 :
    min(
        10,
        text_width_limit / (award_wide * em_safety),
        text_band_h / ((award_n - 1) * line_spacing + 1.2)
    );
award_size = award_size_override > 0 ? award_size_override : award_size_fit;

// Same plaque on the far side of the pole. First line sits toward the pole.
y_name_inner = -y_text_inner;
y_name_outer = -y_text_outer;
name_lines = layout_lines(player_name);
name_n = len(name_lines);
name_wide = name_n == 0 ? 1 : max(max_em(name_lines), 0.01);
name_size_fit = name_n == 0 ? 0 :
    min(
        10,
        text_width_limit / (name_wide * em_safety),
        text_band_h / ((name_n - 1) * line_spacing + 1.2)
    );
name_size = name_size_fit;

// The old frame, as a centerline. One phrase is centered on the front.
frame_w = tier2_w - ring_inset * 2;
frame_r = max(1, tier2_r - ring_inset);
border_hw = (frame_w - ring_w) / 2;
border_cr = frame_r - ring_w / 2;
border_straight = 2 * (border_hw - border_cr);
border_corner = border_cr * PI / 2;
border_perim = 4 * border_straight + 2 * PI * border_cr;
border_em = border_text == "" || border_size <= 0 ? 0 : str_em(border_text);
border_nominal = border_em * border_size;
border_repeats = border_nominal <= 0 ? 0 :
    max(1, round(border_perim / border_nominal));
border_advance = border_repeats == 0 ? 0 : border_perim / border_repeats;
// Arial Bold, valign center. Caps sit inside the em: top of the letters
// about 0.37 em inward, baseline about 0.35 em outward.
border_line = 0.70;
border_gap = 0.55;
border_top_off = 0.37 * border_size + border_gap + border_line / 2;
border_bot_off = 0.35 * border_size + border_gap + border_line / 2;

// League name sits on the center of the tray, same cap the lettering was fit to.
cap_r = top_r;
// Keep the league lines inside the ring. em_safety covers side bearings.
crown_inner_w = (cap_r - crown_ring_inset - crown_ring_w) * 2 - 3.5;
league_lines = layout_lines(league_text);
league_n = len(league_lines);
league_wide = league_n == 0 ? 1 : max(max_em(league_lines), 0.01);
league_size_fit = league_n == 0 ? 0 :
    min(
        9.5,
        crown_inner_w / (league_wide * em_safety),
        (cap_r * 1.35) / ((league_n - 1) * line_spacing + 1.15)
    );
league_size = league_size_override > 0 ? league_size_override : league_size_fit;

// Swap heights. Accent is the only geometry in each of these spans.
z_award0 = plinth_top;
z_award1 = plinth_top + accent_h;
z_band0 = z_award1 + rise;
z_cage0 = z_band0 + band_h;
z_tray0 = z_cage0 + chain_h;
z_top = z_tray0 + basket_h;

echo(str("Award lines (", award_n, "), size ", rnd(award_size), " mm"));
for (i = [0:max(0, award_n - 1)])
    echo(str("  ", i + 1, ": ", award_lines[i]));
echo(str("Player lines (", name_n, "), size ", rnd(name_size), " mm"));
for (i = [0:max(0, name_n - 1)])
    echo(str("  ", i + 1, ": ", name_lines[i]));
echo(str("Border \"", border_text, "\" x ", border_repeats,
    ", size ", rnd(border_size), " mm, pitch ", rnd(border_advance), " mm"));
echo(str("League lines (", league_n, "), size ", rnd(league_size), " mm"));
for (i = [0:max(0, league_n - 1)])
    echo(str("  ", i + 1, ": ", league_lines[i]));
echo(str("Part: ", part));
if (part == "letters")
    echo(str("Letters z 0 to ", rnd(z_award1),
        ". Raised top is ", rnd(accent_h), " mm (", accent_layers, " layers)"));
echo(str("Socket hole r ", rnd(hole_r), " mm, depth ", rnd(socket_depth),
    " mm. Peg r ", rnd(peg_r), " mm, length ", rnd(peg_len), " mm."));
echo(str("Pole r ", rnd(stem_r), " mm, ", rnd(rise),
    " mm above the washer (old pole was ", rnd(pole_h), " mm)."));
echo(str("Assembled height ", rnd(z_top), " mm."));
echo(str("Basket print height ", rnd(z_top - (z_award1 - peg_len)),
    " mm, tray on the bed."));
echo("Filament swaps on the base (change AT this height, before the next layer):");
echo(str("  accent  z = ", rnd(z_award0), "  award text / player name / border / washer"));
echo(str("  body    z = ", rnd(z_award1)));

function rnd(x) = round(x * 100) / 100;

disc_golf_trophy();

module disc_golf_trophy() {
    // "letters" is only the title and the player name.
    // "base" is the plinth, the award band, and the socket.
    // "basket" is the cage, tray on the bed, peg up.
    // "all" shows them seated, with the letters buried by fuse.
    if (part == "letters")
        letter_stack();
    else if (part == "basket")
        basket_for_print();
    else if (part == "base")
        lower_base();
    else {
        lower_base();
        // Hairline gap so the two parts stay separate in the preview mesh.
        translate([0, 0, 0.02])
            basket_seated();
        color("gold")
            translate([0, 0, z_award0 - fuse])
                award_letters(accent_h + fuse);
    }
}

// Tray face on the bed, peg up. Turning the print over seats the peg
// and puts the front back where it was.
module basket_for_print() {
    translate([0, 0, z_top])
        rotate([180, 0, 0])
            basket_seated();
}

// Full height from the bed. Tops land on the accent band. The length
// inside the plinth is the same footprint, so it merges with the base.
module letter_stack() {
    color("gold")
        award_letters(z_award1);
}

// ===== base =====
module lower_base() {
    color("black")
        difference() {
            plinth();
            socket_hole();
        }
    color("gold")
        difference() {
            translate([0, 0, z_award0 - fuse])
                award_static(accent_h + fuse);
            socket_hole();
        }
}

// Blind hole through the washer. The floor stays in the bottom tier.
module socket_hole() {
    translate([0, 0, z_award1 - socket_depth])
        cylinder(r = hole_r, h = socket_depth + 0.6);
    translate([0, 0, z_award1 - 1.0])
        cylinder(r1 = hole_r, r2 = hole_r + 0.8, h = 1.2);
}

// ===== basket =====
// Seated on the base: peg down, tray up. The print module flips this.
module basket_seated() {
    color("peru") {
        translate([0, 0, z_award1 - peg_len])
            pole_shaft();
        translate([0, 0, z_band0 - cone_h])
            pole_cone();
        translate([0, 0, z_band0 - fuse])
            bottom_band();
        translate([0, 0, z_cage0])
            cage();
        translate([0, 0, z_tray0])
            basket();
    }
}

// Peg in the socket, a foot on the washer, then the long pole up into the cage.
module pole_shaft() {
    chamfer = 1.2;
    cylinder(r1 = peg_r - 1.0, r2 = peg_r, h = chamfer);
    translate([0, 0, chamfer - fuse])
        cylinder(r = peg_r, h = peg_len - chamfer + fuse);
    // Wide on the washer, narrow at the pole. 35° either way up.
    hull() {
        translate([0, 0, peg_len])
            cylinder(r = seat_r, h = 0.02);
        translate([0, 0, peg_len + seat_h])
            cylinder(r = stem_r, h = 0.02);
    }
    translate([0, 0, peg_len + seat_h - fuse])
        cylinder(r = stem_r,
            h = (z_cage0 + cone_z0) - (z_award1 + seat_h) + 2 * fuse);
}

module plinth() {
    rounded_rect(tier0_w, tier0_w, tier0_r, tier0_h);
    translate([0, 0, tier0_h - fuse])
        rounded_rect(tier1_w, tier1_w, tier1_r, tier1_h + fuse);
    translate([0, 0, tier0_h + tier1_h - fuse])
        rounded_rect(tier2_w, tier2_w, tier2_r, tier2_h + fuse);
}

// Shell, not a solid cone. A solid cone would cap the open cage with a
// flat bridge once the basket is printed tray-down. The inner wall closes
// onto the pole, on the same 35° slope.
module pole_cone() {
    difference() {
        hull() {
            cylinder(r = stem_r, h = 0.02);
            translate([0, 0, cone_h + 2 * fuse])
                cylinder(r = shell_r_bot, h = 0.02);
        }
        hull() {
            translate([0, 0, -0.04])
                cylinder(r = stem_r - 1.2, h = 0.02);
            translate([0, 0, cone_h + 2 * fuse + 0.04])
                cylinder(r = shell_r_in_bot, h = 0.02);
        }
    }
}

// Ring, same wall as the cage. The core runs through the middle.
module bottom_band() {
    difference() {
        cylinder(r = shell_r_bot, h = band_h + 2 * fuse);
        translate([0, 0, -0.1])
            cylinder(r = shell_r_in_bot, h = band_h + 2 * fuse + 0.2);
    }
}

// Solid cap. The outer face is flat so it sits on the bed; the slicer
// infills the thickness. The crown is a groove in that face.
module basket() {
    difference() {
        // Extra thickness is on the cage side. The outer face stays at basket_h
        // so the print sits flat on the bed.
        translate([0, 0, -fuse])
            cylinder(r = basket_r, h = basket_h + fuse);
        anchor_notches();
        translate([0, 0, basket_h - crown_engrave])
            linear_extrude(crown_engrave + 0.4)
                crown_mark_2d();
    }
}

module cage() {
    difference() {
        union() {
            chain_shell();
            support_cone();
        }
        chain_slots();
    }
}

module chain_shell() {
    rotate_extrude()
        polygon([
            [shell_r_in_bot, 0],
            [shell_r_bot, 0],
            [shell_r_top, chain_h],
            [shell_r_top, chain_h + 0.5],
            [shell_r_in_top, chain_h + 0.5],
            [shell_r_in_top, chain_h]
        ]);
}

module support_cone() {
    // Wide against the tray, narrow on the core. Printed tray-down this
    // narrows as it climbs, so it needs no support.
    hull() {
        translate([0, 0, cone_z0])
            cylinder(r = stem_r, h = 0.02);
        translate([0, 0, chain_h + 0.4])
            cylinder(r = shell_r_in_top + 0.8, h = 0.02);
    }
}

function slot_open(z) =
    let(
        lo = chain_ramp,
        hi = chain_h - chain_ramp
    )
    z <= chain_z0 || z >= chain_z_close ? 0 :
    z < lo ? (z - chain_z0) / (lo - chain_z0) :
    z > hi ? (chain_z_close - z) / (chain_z_close - hi) :
    1;

// Slots between chains. Each slot tapers shut at both ends.
module chain_slots() {
    samples = 16;
    z_lo = chain_z0 + 0.5;
    z_hi = chain_z_close - 0.5;
    for (k = [0:chain_count - 1])
        rotate([0, 0, k * 360 / chain_count + 180 / chain_count])
            hull()
                for (s = [0:samples])
                    slot_section(z_lo + (z_hi - z_lo) * s / samples);
}

// Narrow at the pole, wide at the skin, so the chains stay attached
// to the center and still read as separate from the side.
function shell_rout(z) =
    z >= chain_h ? shell_r_top :
    shell_r_bot + (shell_r_top - shell_r_bot) * (z / chain_h);

function shell_rin(z) =
    z >= chain_h ? shell_r_in_top :
    shell_r_in_bot + (shell_r_in_top - shell_r_in_bot) * (z / chain_h);

module slot_section(z) {
    open = max(0, min(1, slot_open(z)));
    r_out = shell_rout(z) + 1.3;
    r_in = shell_rin(z) - 0.4;
    hull() {
        translate([0, r_in, z])
            cube([max(0.04, r_in * chain_gap_r * open), 0.7, 0.02], center = true);
        translate([0, r_out, z])
            cube([max(0.04, r_out * chain_gap_r * open), 0.7, 0.02], center = true);
    }
}

// Shallow nicks in the tray wall, clear of the face that sits on the bed.
module anchor_notches() {
    notch_h = 5;
    zc = basket_h - crown_engrave - notch_h / 2 - 2.4;
    for (k = [0:notch_count - 1])
        rotate([0, 0, k * 360 / notch_count + 180 / notch_count])
            translate([0, basket_r - 0.6, zc])
                cube([2.4, 3.6, notch_h], center = true);
}

// ===== accent bands (second filament) =====
module award_static(h) {
    cylinder(r = collar_r, h = h);
    if (border_repeats > 0) {
        border_rules(h);
        linear_extrude(h)
            border_labels();
    }
}

module award_letters(h) {
    if (award_n > 0)
        linear_extrude(h)
            award_labels();
    if (name_n > 0)
        linear_extrude(h)
            name_labels();
}

module award_band(h) {
    award_static(h);
    award_letters(h);
}

// One rule inside the letters, one outside. Same band, so no extra swap.
module border_rules(h) {
    top_hw = border_hw - border_top_off;
    top_cr = border_cr - border_top_off;
    bot_hw = border_hw + border_bot_off;
    bot_cr = border_cr + border_bot_off;
    if (top_cr > border_line)
        rounded_rect_ring(top_hw * 2 + border_line, top_hw * 2 + border_line,
            top_cr + border_line / 2, border_line, h);
    rounded_rect_ring(bot_hw * 2 + border_line, bot_hw * 2 + border_line,
        bot_cr + border_line / 2, border_line, h);
}

module award_labels() {
    pitch = award_size * line_spacing;
    block = (award_n - 1) * pitch;
    y_center = (y_text_inner + y_text_outer) / 2;
    y0 = y_center + block / 2;
    for (i = [0:award_n - 1])
        translate([0, y0 - i * pitch, 0])
            text(award_lines[i],
                size = award_size,
                font = trophy_font,
                halign = "center",
                valign = "center");
}

// Turned 180° so the name reads when the back of the base faces you.
module name_labels() {
    pitch = name_size * line_spacing;
    block = (name_n - 1) * pitch;
    y_center = (y_name_inner + y_name_outer) / 2;
    y0 = y_center - block / 2;
    for (i = [0:name_n - 1])
        translate([0, y0 + i * pitch, 0])
            rotate([0, 0, 180])
                text(name_lines[i],
                    size = name_size,
                    font = trophy_font,
                    halign = "center",
                    valign = "center");
}

// Tops point inward, same as the award line, so each side reads when it faces you.
module border_char(rep, i) {
    em_before = cum_em(border_text, i);
    em_here = glyph_em(border_text[i]);
    s = -border_advance / 2
        + rep * border_advance
        + (em_before + em_here / 2) / border_em * border_advance;
    pose = border_pose(s);
    translate([pose[0], pose[1]])
        rotate([0, 0, pose[2]])
            text(border_text[i],
                size = border_size,
                font = trophy_font,
                halign = "center",
                valign = "center");
}

module border_labels() {
    n = len(border_text);
    for (rep = [0:border_repeats - 1])
        for (i = [0:n - 1])
            if (border_text[i] != " ")
                border_char(rep, i);
}

module crown_mark_2d() {
    ring_r = cap_r - crown_ring_inset - crown_ring_w / 2;
    difference() {
        circle(r = ring_r + crown_ring_w / 2);
        circle(r = ring_r - crown_ring_w / 2);
    }
    if (league_n > 0)
        crown_labels();
}

module crown_band(h) {
    ring_r = cap_r - crown_ring_inset - crown_ring_w / 2;
    rotate_extrude()
        translate([ring_r, h / 2])
            square([crown_ring_w, h], center = true);
    if (league_n > 0)
        linear_extrude(h)
            crown_labels();
}

module crown_labels() {
    pitch = league_size * line_spacing;
    block = (league_n - 1) * pitch;
    for (i = [0:league_n - 1])
        translate([0, block / 2 - i * pitch, 0])
            text(league_lines[i],
                size = league_size,
                font = trophy_font,
                halign = "center",
                valign = "center");
}

// ===== primitives =====
module rounded_rect(w, d, r, h) {
    rr = min(r, min(w, d) / 2);
    hull()
        for (x = [-1, 1], y = [-1, 1])
            translate([x * (w / 2 - rr), y * (d / 2 - rr), 0])
                cylinder(r = rr, h = h);
}

module rounded_rect_ring(w, d, r, thickness, h) {
    ri = max(0.8, r - thickness);
    difference() {
        rounded_rect(w, d, r, h);
        translate([0, 0, -0.1])
            rounded_rect(w - thickness * 2, d - thickness * 2, ri, h + 0.2);
    }
}

module ring2d_extrude(d, width, h) {
    linear_extrude(h)
        difference() {
            circle(d = d);
            circle(d = d - width * 2);
        }
}
