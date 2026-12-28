include <params.scad>

module wedge_solid(inset = 0, z_drop = 0) {
    w = width - 2 * inset;
    d = depth - 2 * inset;
    fh = front_height - z_drop;
    rh = rear_height - z_drop;
    
    intersection() {
        translate([0, depth / 2, 0])
            linear_extrude(height = rear_height + 20)
                rounded_rect_2d(w, d, max(0.5, corner_r - inset));
        
        translate([0, inset, 0])
            rotate([90, 0, 90])
                linear_extrude(height = width + 10, center = true)
                    polygon([
                        [0, -1],
                        [d, -1],
                        [d, rh],
                        [0, fh]
                    ]);
    }
}

module top_shell() {
    shelf_top_z  = usbc_z - usbc_drop;
    shelf_t      = 2.6;
    inner_rear_y = depth - wall;
    
    difference() {
        union() {
            difference() {
                wedge_solid(0, 0);
                translate([0, 0, -1])
                    wedge_solid(wall, top_plate_t);
            }
            
            // 1. Corner screw gussets (fused into walls + roof, support-free)
            intersection() {
                wedge_solid(wall - 0.4, top_plate_t - 0.4);
                
                for (sx = [-1 : 2 : 1], sy = [0 : 1]) {
                    bx = sx * (width/2 - wall - 4.2);
                    by = (sy == 0) ? (wall + 4.2) : (depth - wall - 4.2);
                    wx = sx * (width/2 - wall);
                    wy = (sy == 0) ? wall : (depth - wall);
                    
                    translate([0, 0, lid_t])
                        hull() {
                            translate([bx, by, 0])
                                cylinder(d = 8.4, h = rear_height);
                            translate([wx, by, 0])
                                cylinder(d = 3.0, h = rear_height);
                            translate([bx, wy, 0])
                                cylinder(d = 3.0, h = rear_height);
                            translate([wx, wy, 0])
                                cylinder(d = 3.0, h = rear_height);
                        }
                }
            }
            
            // 2. Support-Free USB-C Breakout Shelf
            // Ramp sits ABOVE the shelf (connecting to the ceiling) so when flipped
            // upside down for printing, it builds upward at ~27° with ZERO supports!
            intersection() {
                wedge_solid(wall - 0.4, top_plate_t - 0.4);
                
                translate([usbc_x, inner_rear_y, shelf_top_z]) {
                    difference() {
                        // Solid block from shelf bottom all the way up to the inner roof
                        translate([0, -(usbc_pcb_d + 2.0)/2 + 0.4, 8.0])
                            cube([usbc_pcb_w + 3.6, usbc_pcb_d + 2.8, 28.0], center = true);
                        
                        // Angled front relief slope so the downward-facing shelf edge
                        // prints at a steep ~27° angle when flipped upside down
                        rotate([90, 0, 90])
                            linear_extrude(height = usbc_pcb_w + 6.0, center = true)
                                polygon([
                                    [-usbc_pcb_d - 3.0, -shelf_t - 1.0],
                                    [-usbc_pcb_d - 3.0, 26.0],
                                    [0.5, 26.0],
                                    [-usbc_pcb_d - 1.5, -shelf_t]
                                ]);
                        
                        // Recessed PCB pocket (1.6mm board + clearance above for receptacle & wires)
                        translate([0, -(usbc_pcb_d + 2.0)/2 + 0.4, 13.0])
                            cube([usbc_pcb_w, usbc_pcb_d + 2.5, 26.0], center = true);
                    }
                }
            }
            
            // 3. 4x Screen mounting posts on underside of top plate
            translate([0, depth/2, (front_height + rear_height)/2])
                rotate([slope_a, 0, 0])
                    translate([0, scr_y_offset, -top_plate_t])
                        for (mx = [-1 : 2 : 1], my = [-1 : 2 : 1]) {
                            translate([mx * scr_hole_dx/2, my * scr_hole_dy/2, -5.0])
                                difference() {
                                    cylinder(d = scr_post_d, h = 5.0);
                                    cylinder(d = scr_screw_d, h = 5.2);
                                }
                        }
        }
        
        // Drill M2.5 pilot holes into USB-C shelf for H1 & H2 mounting holes
        for (hx = [-1 : 2 : 1]) {
            translate([usbc_x + hx * usbc_hole_dx/2, inner_rear_y - usbc_hole_dy, shelf_top_z - shelf_t - 2.0])
                cylinder(d = 2.2, h = shelf_t + 3.0);
        }
        
        // Drill M3 self-tap pilot holes into corner screw gussets
        for (sx = [-1 : 2 : 1], sy = [0 : 1]) {
            bx = sx * (width/2 - wall - 4.2);
            by = (sy == 0) ? (wall + 4.2) : (depth - wall - 4.2);
            max_hole_z = (sy == 0) ? (front_height - top_plate_t - 2.0) : (rear_height - top_plate_t - 2.0);
            translate([bx, by, lid_t - 0.5])
                cylinder(d = 2.4, h = max_hole_z - lid_t);
        }
        
        // Cutouts on Angled Top Face
        translate([0, depth/2, (front_height + rear_height)/2])
            rotate([slope_a, 0, 0]) {
                // 1. 2.0" Display Active Window
                translate([0, scr_y_offset, 0])
                    cube([scr_win_w, scr_win_h, 20], center = true);
                
                // 2. Bottom Row: 7x White Keys (C, D, E, F, G, A, B)
                for (i = [0 : 6]) {
                    kx = (i - 3.0) * mx_pitch;
                    translate([kx, white_row_y, 0])
                        cube([mx_cutout, mx_cutout, 20], center = true);
                }
                
                // 3. Second Row: 5x Black Keys (C#, D#, skip E-F gap, F#, G#, A#)
                for (b = [0 : 5]) {
                    if (b != 2) {
                        kx = (b - 2.5) * mx_pitch;
                        translate([kx, black_row_y, 0])
                            cube([mx_cutout, mx_cutout, 20], center = true);
                    }
                }
                
                // 4. Upper Left & Right Rotary Encoders
                for (sx = [-1 : 2 : 1]) {
                    translate([sx * side_col_x, enc_y, 0])
                        cylinder(d = enc_hole_d, h = 20, center = true);
                }
                
                // 5. Left & Right Side Function Keys (under encoders)
                for (sx = [-1 : 2 : 1]) {
                    translate([sx * side_col_x, side_key_y, 0])
                        cube([mx_cutout, mx_cutout, 20], center = true);
                }
            }
            
        // Side Power Rocker Cutout (Left Wall)
        translate([-width/2, rocker_y, rocker_z])
            cube([wall * 4, rocker_w, rocker_h], center = true);
            
        // Rear Wall Cutouts (2x 3.5mm TRS + USB-C)
        translate([trs_x1, depth, trs_z])
            rotate([90, 0, 0])
                cylinder(d = trs_hole_d, h = wall * 4, center = true);
                
        translate([trs_x2, depth, trs_z])
            rotate([90, 0, 0])
                cylinder(d = trs_hole_d, h = wall * 4, center = true);
                
        translate([usbc_x, depth, usbc_z])
            rotate([90, 0, 0])
                linear_extrude(height = wall * 4, center = true)
                    rounded_rect_2d(usbc_w, usbc_h, usbc_h/2 - 0.1);
    }
}

// Flipped onto the angled face for support-free 3D printing
rotate([180 - slope_a, 0, 0])
    top_shell();
