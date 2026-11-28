linear_extrude(height=1.2) {
text_banner_2d();
}

module text_banner_2d() {
    translate([0, 0, 0])
        text("Evan",
             size=8,
             font="Arial:style=Bold",
             halign="center",
             valign="center");

    translate([0, -10, 0])
        text("Sutherland",
             size=8,
             font="Arial:style=Bold",
             halign="center",
             valign="center");

    translate([0, -24, 0])
        text("#181840",
             size=5,
             font="Arial:style=Bold",
             halign="center",
             valign="center");

    translate([0, -32, 0])
        text("608-289-2089",
             size=5,
             font="Arial:style=Bold",
             halign="center",
             valign="center");
}