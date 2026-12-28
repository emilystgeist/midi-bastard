include <params.scad>

module bottom_plate() {
    difference() {
        union() {
            // Base plate matching inner cavity footprint
            translate([0, depth/2, lid_t/2])
                linear_extrude(height = lid_t, center = true)
                    rounded_rect_2d(width - 2*wall - 2*lid_tol, depth - 2*wall - 2*lid_tol, max(0.5, corner_r - wall));
            
            // 18650 Battery Cradle along rear floor
            translate([0, depth - wall - bat_wid/2 - 3.5, lid_t + 4.0]) {
                difference() {
                    cube([bat_len + 3.2, bat_wid + 3.2, 8.0], center = true);
                    translate([0, 0, 1.5])
                        cube([bat_len, bat_wid, 9.0], center = true);
                }
            }
            
            // Raspberry Pi Pico 2 (RP2350) Mounting Posts (47mm x 11.4mm holes)
            translate([-28, 36, lid_t])
                for (px = [-1 : 2 : 1], py = [-1 : 2 : 1]) {
                    translate([px * 23.5, py * 5.7, 0])
                        difference() {
                            cylinder(d = 4.2, h = 4.0);
                            cylinder(d = 1.8, h = 4.5);
                        }
                }
        }
        
        // Corner countersunk holes matching top_shell bosses
        for (sx = [-1 : 2 : 1], sy = [0 : 1]) {
            bx = sx * (width/2 - wall - 4.2);
            by = (sy == 0) ? (wall + 4.2) : (depth - wall - 4.2);
            translate([bx, by, -0.1]) {
                cylinder(d = 3.3, h = lid_t + 1);
                cylinder(d1 = 6.2, d2 = 3.3, h = 1.6);
            }
        }
    }
}

bottom_plate();
