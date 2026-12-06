// A union, a difference and a 2D extrusion: the node kinds the CSG export
// carries for ThunderealCAD's import.
difference() {
    union() {
        cube([10, 10, 10]);
        translate([5, 5, 10]) sphere(r = 4, $fn = 24);
    }
    translate([5, 5, -1]) cylinder(h = 12, r = 2, $fn = 24);
}
translate([20, 0, 0]) linear_extrude(height = 3) circle(r = 3, $fn = 16);
