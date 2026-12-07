// Five overlapping hearts spelling EGGOS. Two prints.
//
//   part = "chain"   — the hearts. Rigid filament. Pockets face up. No supports.
//   part = "letters" — E G G O S. Glow TPU. Press each letter into its heart.
//   part = "both"    — assembled preview. Do not export this.
//
// Pockets are blind, so the middle of the O and the bowl of the G stay
// attached to the floor. Letters finish flush with the face.
// The bottom of each letter is tapered so it starts in, then the walls are a
// snug fit. If a letter will not seat, raise fit_gap. If it rattles, lower it.
// Tuned for Arial Bold.

/* [Export] */
part = "letters"; // [both:Assembled preview, chain:Heart chain, letters:Glow letters]

/* [Hearts] */
heart_w = 40;          // width of one heart
heart_h = 41;          // taller than the raw curve, so the E clears the cleft
overlap = 7;           // how far neighbors share a wall
plate_t = 6;           // chain thickness
chain_round = 0.8;     // soften the point and the notches between hearts

/* [Letters] */
letter_size = 14;
pocket_depth = 3;      // letter thickness, and how deep it sits
fit_gap = 0.15;        // extra room around each letter. Snug for TPU.
lead_h = 0.6;          // tapered start on the bottom of each letter
lead_inset = 0.30;     // how much that start is narrowed

/* [Hidden] */
word = "EGGOS";
font_name = "Arial:style=Bold";
// Cap height is letter_size. The baseline sits half of that below the
// heart center, so each capital is centered in its heart.
letter_baseline_y = -letter_size / 2;
// Classic heart x = 16 sin^3 t, y = 13 cos t - 5 cos 2t - 2 cos 3t - cos 4t.
// Sampled bounds: x -16..16, y -17..11.923247.
heart_raw_w = 32;
heart_raw_h = 28.923247;
heart_raw_cy = -2.5383765;
heart_steps = 180;
count = len(word);
pitch = heart_w - overlap;
row_origin = -(count - 1) * pitch / 2;
$fn = 48;

assert(pocket_depth + 1.5 <= plate_t, "pocket leaves less than 1.5 mm of floor");
assert(lead_h < pocket_depth, "lead_h must be shorter than the letter");
assert(overlap > 2 && overlap < heart_w * 0.45, "overlap is outside a chain");

function heart_raw(t) = [
    16 * sin(t) * sin(t) * sin(t),
    13 * cos(t) - 5 * cos(2 * t) - 2 * cos(3 * t) - cos(4 * t)
];

module heart_2d() {
    polygon([
        for (i = [0:heart_steps - 1])
            let (p = heart_raw(i * 360 / heart_steps))
            [
                p[0] / heart_raw_w * heart_w,
                (p[1] - heart_raw_cy) / heart_raw_h * heart_h
            ]
    ]);
}

module heart_chain_2d() {
    offset(r = -chain_round)
        offset(r = chain_round)
            for (i = [0:count - 1])
                translate([row_origin + i * pitch, 0])
                    heart_2d();
}

module letter_2d(ch) {
    translate([0, letter_baseline_y])
        text(ch,
             size = letter_size,
             font = font_name,
             halign = "center",
             valign = "baseline");
}

module pockets() {
    for (i = [0:count - 1])
        translate([row_origin + i * pitch, 0, plate_t - pocket_depth])
            linear_extrude(pocket_depth + 0.02)
                offset(r = fit_gap)
                    letter_2d(word[i]);
}

module heart_chain() {
    difference() {
        linear_extrude(plate_t)
            heart_chain_2d();
        pockets();
    }
}

// Bottom lead_h is narrowed so the letter finds the pocket. The rest is the
// full glyph, which is what grips.
module letter_insert(ch) {
    steps = 4;
    for (s = [0:steps - 1]) {
        inset = lead_inset * (steps - s) / steps;
        translate([0, 0, s * lead_h / steps])
            linear_extrude(lead_h / steps + 0.02)
                offset(r = -inset)
                    letter_2d(ch);
    }
    translate([0, 0, lead_h])
        linear_extrude(pocket_depth - lead_h)
            letter_2d(ch);
}

module letters() {
    for (i = [0:count - 1])
        translate([row_origin + i * pitch, 0, 0])
            letter_insert(word[i]);
}

if (part == "chain")
    heart_chain();
else if (part == "letters")
    letters();
else {
    color("#e23b6a")
        heart_chain();
    color("#c6ff4a")
        translate([0, 0, plate_t - pocket_depth])
            letters();
}
