// ============================================================================
// Shared Parameters & Helpers for RP2350 Wedge Enclosure (12-Key Octave Layout)
// ============================================================================

width         = 146;
depth         = 98;
front_height  = 24;
rear_height   = 56;
wall          = 2.6;
top_plate_t   = 1.6;
corner_r      = 4.0;

// --- 2.0" ST7789V Display (Horizontal Orientation) ---
scr_win_w     = 41.6;
scr_win_h     = 31.4;
scr_hole_dx   = 53.0;
scr_hole_dy   = 30.0;
scr_post_d    = 5.2;
scr_screw_d   = 2.2;
scr_y_offset  = 21.0;

// --- Mechanical Keys & EC11 Encoders ---
mx_cutout     = 14.05;
mx_pitch      = 19.05;
enc_hole_d    = 7.2;
side_col_x    = 57.5;
white_row_y   = -35.0;
black_row_y   = -15.95;
enc_y         = 31.0;
side_key_y    = 9.0;

// --- Side Power Rocker Switch (Left Wall) ---
rocker_w      = 19.2;
rocker_h      = 13.0;
rocker_y      = 46.0;
rocker_z      = 15.0;

// --- Rear Wall I/O (2x 3.5mm TRS Jacks + 6-Pin USB-C Breakout Shelf) ---
trs_hole_d    = 6.2;
trs_x1        = -44.0;
trs_x2        = -22.0;
trs_z         = 36.0;

usbc_w        = 9.3;
usbc_h        = 3.5;
usbc_x        = 36.0;
usbc_z        = 36.0;
usbc_pcb_w    = 22.5;   // Breakout board width (22.1mm + tolerance)
usbc_pcb_d    = 14.5;   // Breakout board depth (14.0mm + tolerance)
usbc_hole_dx  = 17.0;   // H1-to-H2 mounting hole spacing
usbc_hole_dy  = 4.5;    // Hole distance from front PCB edge
usbc_drop     = 3.2;    // PCB thickness (1.6mm) + half receptacle height (1.6mm)

// --- Bottom Plate & 18650 Battery Cradle ---
lid_t         = 2.4;
lid_tol       = 0.25;
bat_len       = 78.0;
bat_wid       = 21.5;

$fn = 48;

run_y   = depth - 2 * wall;
rise_z  = rear_height - front_height;
slope_a = atan2(rise_z, depth);
slope_l = sqrt(depth * depth + rise_z * rise_z);

module rounded_rect_2d(w, d, r) {
    offset(r = r) offset(delta = -r)
        square([w, d], center = true);
}
