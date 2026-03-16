// Cable Holder (Updated with a stepped edge)
// All dimensions are in millimeters

length = 45;       // 4.5cm total length
width = 20;        // 2cm width
thickness = 2;     // 2mm max base thickness
step_h = 1.2;      // 1.2mm height where the lip drops down behind the hook
edge_thick = 0.6;  // 0.6mm thickness at the very ends
overhang = 1;      // 1mm space behind the outer edge of the hook

margin = 2;        // 2mm empty space on each side (Y-axis)
hook_w = width - (2 * margin); // 1.6cm hook width (16mm)

hook_h = 7;        // 7mm total height of the hook
wall = 2;          // 2mm wall thickness for the vertical stem

// --- ADJUST THIS VARIABLE ---
hook_overhang = 1.5; // How far the hook catch points inward
// ----------------------------

hook_nose = wall + hook_overhang; 
gap_h = 3;         // 3mm gap from the base to the bottom of the catch

module base_plate() {
    // Generate a profile with a distinct "step" down behind the hooks
    translate([0, width, 0])
    rotate([90, 0, 0])
    linear_extrude(width) {
        polygon([
            [0, 0],                               // Bottom left
            [length, 0],                          // Bottom right
            [length, edge_thick],                 // Top right thin edge
            [length - overhang, step_h],          // Right lip step (low)
            [length - overhang, thickness],       // Right main base (high)
            [overhang, thickness],                // Left main base (high)
            [overhang, step_h],                   // Left lip step (low)
            [0, edge_thick]                       // Top left thin edge
        ]);
    }
}

module hook() {
    // Hook coordinates relative to the flat top of the base
    translate([0, hook_w, 0])
    rotate([90, 0, 0])
    linear_extrude(hook_w) {
        polygon([
            [0, 0],                             // Outer bottom
            [wall + 0.6, 0],                    // Reinforcing chamfer base
            [wall, 0.6],                        // Reinforcing chamfer top
            [wall, gap_h],                      // Inner wall straight up
            [hook_nose, gap_h],                 // Catch tip overhang
            [0.5, hook_h],                      // Slanted lead-in
            [0, hook_h]                         // Top flat edge
        ]);
    }
}

// Assemble everything
union() {
    base_plate();

    // Left hook
    translate([overhang, margin, thickness])
    hook();

    // Right hook
    translate([length - overhang, margin, thickness])
    mirror([1, 0, 0]) 
    hook();
}