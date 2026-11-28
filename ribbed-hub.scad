// Ribbed hub. One piece.
// Print it cap-down, so the open cup faces up and the pins are on the bed.
//
// Measured: cap, pin diameter, 19.3 mm clear between the pins,
// 44 mm from the open end to the top of the cap, holes 3.7 and 9 mm,
// 24.5 mm across the outside of opposite rib cylinders.
// The pins in the photos are short and sit across the cap from each other.
// They stand above the 44 mm.

/* [Cap] */
cap_d = 30;
cap_h = 2.5;

/* [Pins] */
pin_d = 4.62;
pin_h = 1.66;
pin_gap = 19.3;        // clear distance between the pins, not center to center
pin_angle = 180;       // across the cap from each other

/* [Bore] */
bore_d = 9;            // wide inset in the cap
bore_drop = 4;         // push the inset floor down from the cap
hole_d = 3.7;          // smaller hole through the floor
boss_d = 8.2;          // ring around that hole, inside the cup
boss_h = 2.6;

/* [Skirt] */
hub_h = 44;            // open end to the top of the cap
hub_w = 24.5;          // max width across opposite rib cylinders
valley_d = 20;        // shaft diameter between the cylinder nodes
rib_count = 6;
rib_d = 4.2;           // round rib thickness
rib_taper = 4;         // ribs narrow over this height at the open end
tab_l = 14.5;         // along the skirt, up against the cap
tab_w = 2;             // across the fin
tab_d = 3.5;           // how far it sticks out from the core

/* [Cup] */
floor_t = 2.2;         // solid web under the cap

/* [Hidden] */
$fn = 72;
overlap = 0.2;

skirt_h = hub_h - cap_h;
// The inset is deeper than the cap, so the cup stops lower and keeps a floor under it.
cup_depth = skirt_h - floor_t - bore_drop;
pin_from_hole = (pin_gap + pin_d) / 2;

module ribbed_hub() {
    difference() {
        union() {
            difference() {
                union() {
                    color("red")
                    cylinder(d = valley_d, h = skirt_h);
                    outer_ribs();
                    side_tabs();
                    translate([0, 0, skirt_h - overlap])
                        color("orange")
                        cylinder(d = cap_d, h = cap_h + overlap);
                    pins();
                }
                translate([0, 0, -0.1])
                    cylinder(d = valley_d - 3.2, h = cup_depth + 0.1);
            }
            translate([0, 0, cup_depth - boss_h])
                cylinder(d = boss_d, h = boss_h + overlap);
        }
        translate([0, 0, -1])
            cylinder(d = hole_d, h = skirt_h + cap_h + pin_h + 2);
        // Height grows with bore_drop so the cutter still clears the top of the cap.
        translate([0, 0, skirt_h - overlap - bore_drop])
            cylinder(d = bore_d, h = cap_h + pin_h + 2 + bore_drop);
    }
}

module outer_ribs() {
    // Outer faces of opposite ribs land on hub_w.
    rib_r = hub_w / 2 - rib_d / 2;
    for (i = [0:rib_count - 1])
        rotate([0, 0, i * 360 / rib_count]) {
            translate([rib_r, 0, rib_taper])
                cylinder(d = rib_d, h = skirt_h - rib_taper);
            hull() {
                translate([rib_r, 0, rib_taper - overlap])
                    cylinder(d = rib_d, h = overlap);
                translate([valley_d / 2 - 0.5, 0, 0])
                    cylinder(d = 0.6, h = overlap);
            }
        }
}

// One flat fin in each gap, top end against the cap.
module side_tabs() {
    for (i = [0:rib_count - 1])
        rotate([0, 0, i * 360 / rib_count + 180 / rib_count])
            translate([valley_d / 2 - 0.4, -tab_w / 2, skirt_h - tab_l])
                cube([tab_d + 0.4, tab_w, tab_l + overlap]);
}

module pins() {
    for (i = [0:1])
        rotate([0, 0, i * pin_angle])
            translate([pin_from_hole, 0, skirt_h + cap_h - overlap])
                cylinder(d = pin_d, h = pin_h + overlap);
}

echo(str("Cap ", cap_d, " x ", cap_h));
echo(str("Pins d", pin_d, " h", pin_h, ", ", pin_gap, " mm between them (", pin_from_hole, " mm from the hole)"));
echo(str("Bore d", bore_d, ", floor ", bore_drop, " mm down, through hole d", hole_d, ", boss d", boss_d));
echo(str("Hub ", hub_h, " mm to the cap, skirt ", skirt_h, ", width ", hub_w, ", ribs taper ", rib_taper, " mm"));

ribbed_hub();
