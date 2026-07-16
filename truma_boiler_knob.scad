$fn = 100;
material = 1.6;
dKnob = 40;
hKnob = 10;

steg = 1.6;
dCon = 7.5;
dConUpper = 5.8;


translate([10, 10, 0]) {
    difference() {
        rounded_cylinder(r = dKnob / 2, h = hKnob, n = material);
        translate([0, 0, material]) {
            rounded_cylinder(h = hKnob, r = dKnob / 2 - material, n = material);
        }
    }

    difference() {
        cylinder(h = hKnob, r = dCon / 2 + material);
        cylinder(h = hKnob, r = dCon / 2);
    }

    difference() {
        cylinder(h = hKnob + steg, r = dConUpper / 2 + material);
        cylinder(h = hKnob + steg, r = dConUpper / 2);
    }


    translate([0, dCon / 6, 0]) {
        cube([dCon / 2 - 1, dCon / 3, hKnob + steg]);
    }

    translate([0, -dCon / 6 - dCon / 3, 0]) {
        cube([dCon / 2 - 1, dCon / 3, hKnob + steg]);
    }
}

module rounded_cylinder(r, h, n) {
    rotate_extrude(convexity = 1) {
        offset(r = n) offset(delta = -n) square([r, h]);
        square([n, h]);
    }
}

