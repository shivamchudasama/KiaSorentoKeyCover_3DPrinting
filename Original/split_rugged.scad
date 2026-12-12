// =============================================================================
// Kia Sorento Key Case - 2-Part Clamshell Split for ASA 3D Printing
// =============================================================================
// Material: ASA (Rigid filament, low flex, ~0.5% shrinkage)
// Purpose:  Splits the digital key fob case at the parting line (Z = 0)
//           into Upper and Lower shells so the rigid key fob can be inserted
//           easily and the two halves join securely, yet open by hand.
//
// The side windows (Z -4.2 .. +4.2) leave only four wall posts crossing Z = 0,
// 0.7 - 1.6 mm thick; no wall is thicker than ~2 mm. joint_style selects:
//
// press_fit Half-lap with crush ribs (friction; proved too loose).
//           - Within a belt around the parting line every post is thickened
//             OUTWARD to at least min_wall.
//           - Lower half: the inner tongue_w of the wall rises tongue_h above
//             Z = 0 as a tongue, with a lead-in chamfer and vertical crush ribs
//             on its outer face.
//           - Upper half: matching slot (tongue_w + clearance wide, slightly
//             deeper than the tongue) so the halves seat on the outer shoulder.
//           - Pry notch in the lower half's outer shoulder for opening.
// snap      Four cantilever arms hang from the upper rim on the wall posts
//           (the side windows are left clear for the fob's buttons); each hook
//           clicks into a notch in the lower rim. The wall is thickened
//           outward around each latch (both halves) so the arm runs in a
//           pocket that stays closed to the outside. The halves pull apart by
//           hand (hook_return_angle < 90).
// hinge     Pin hinge at the top-arc apex (pin = 1.75 mm filament offcut) and
//           two snap latches on the posts near the open end.
// magnet    Four external lugs at the seam, each holding a 5 x 2 mm magnet
//           pair (glued, flush with the seam face), plus the press-fit tongue
//           without ribs as a shear locator.
//
// Rugged:   (this copy, snap, hinge and magnet) styling after a rugged-case
//           concept, on top of the unchanged joints:
//           - an orange seam band round the four wall posts (never in front
//             of a side window), interrupted by the grey latch pads and
//             magnet lugs;
//           - grey corner bumpers, flush with the outer faces, from |Z| =
//             bumper_z0 out; their flat seam-side faces are the grip for
//             pulling the halves apart (they replace the grip ridges);
//           - debossed face styling: window bezel, panel outline, three slots
//             and side grip lines on the upper face, a hexagonal emblem and
//             the same grooves on the lower face.
//           colour_part splits each half into a grey body and an orange
//           accent (the band) for a two-colour (AMS) print; "all" is the
//           single-colour half.
//           Changes to split.scad must be carried into this copy by hand.
//
// KIA logo: the base model engraves it 0.2 mm deep in the lower half's outer
//           face; it is cut kia_depth deep, and colour_part = "kia" gives the
//           flush inlay that fills it, for a second colour.
// Logo:     B3D_Labs.svg, small, cut logo_depth into the upper half's outer
//           face directly behind the KIA logo; on the upper half,
//           colour_part = "kia" gives its inlay, so both logos share a colour.
// Branding: branding = "b3d" drops the KIA logo (fills the engraving flush) and
//           enlarges the B3D Labs one, for copies to sell (Snap_B3D/).
//
// Printing: Print both halves outer face down (flip the upper half 180 deg in
//           the slicer). Print part = "coupon" first; it tests the selected
//           joint_style.
// =============================================================================

/* [Render Options] */
// Select which component to display or export
part = "assembly"; // ["assembly", "exploded", "upper", "lower", "coupon"]

// Select joint mechanism (the rugged styling covers snap, hinge and magnet)
joint_style = "snap"; // ["press_fit", "snap", "hinge", "magnet", "flat"]

// Colour split for a two-colour print: the grey body, the orange accent, the
// logo inlay (KIA in the lower face, B3D Labs in the upper; orange, like the
// accent), or the whole half for a single-colour print
colour_part = "all"; // ["all", "body", "accent", "kia"]

/* [Joint Parameters] */
// Minimum wall thickness at the joint; thinner posts are thickened outward (mm)
min_wall = 1.7;

// Width of the tongue, measured from the inner (cavity) face (mm)
tongue_w = 0.8;

// Height of the tongue above the parting plane (mm)
tongue_h = 2.0;

// Side gap between tongue face and slot wall (mm)
// Choose with the test coupon: 0.05 / 0.10 / 0.15
clearance = 0.10;

// Extra slot depth so the halves seat on the outer shoulder, not the tongue tip (mm)
slot_extra_depth = 0.2;

// 45 deg lead-in chamfer on the tongue's outer top edge (mm)
lead_in = 0.4;

// 45 deg chamfer on the slot mouth (mm)
slot_chamfer = 0.3;

// Crush rib protrusion from the tongue face; interference = rib_height - clearance (mm)
rib_height = 0.30;

// Crush rib footprint radius (rib width ~ 2 x rib_r) (mm)
rib_r = 0.45;

/* [Thickening Belt] */
// Half-height of the full-thickness belt around Z = 0 (mm)
belt_half = 3.0;

// How far past a post the thickening may reach; also the 45 deg taper length (mm)
belt_reach = 1.05;

/* [Pry Notch] */
// X centre of the notch on the top arc (mm)
notch_x = 21;
notch_w = 3.0;
notch_h = 1.0;
notch_d = 0.8;

/* [Rugged Band] */
// The band runs round the wall posts between these two offsets of the fob
// cavity; it starts 0.3 mm inside the wall (posts are >= 0.68 mm thick) and
// its outer face sits band_off out, ~0.8-1.7 mm proud of the posts and 1.2 mm
// below the latch pads' outer faces (pad_t = 3.6), so the pads stand proud (mm)
band_off = 2.4;
// Full-depth half-height about the seam; beyond it the band tapers back at
// 45 deg so it prints without supports (mm)
band_h = 3.0;
// The band tapers back to this offset from the cavity, inside the wall (mm)
band_taper_to = 0.8;
// Inner offset of the orange accent; the body keeps the inner liner (mm)
band_in = 1.0;
// The band stops 2 x accent_margin short of the latch pads and magnet lugs;
// the accent is cut accent_margin past the band's ends and top, so no accent
// face coincides with a band, pad or lug face (mm)
accent_margin = 0.3;
// Hinge: band gap either side of the knuckle span (mm)
hinge_band_gap = 1.0;

/* [Bumpers] */
// How far a bumper stands out from the outer outline (mm)
bumper_p = 1.5;
// How far a bumper reaches inward, filling the rounded face edge (mm)
bumper_in = 3.2;
// |Z| of a bumper's flat seam-side face: above the side windows (4.2) and the
// open end's fob slot (5.67); the bumper runs from here to the outer face (mm)
bumper_z0 = 6.0;
// Corner rounding of a bumper in plan view (mm)
bumper_round = 0.8;

/* [Face Styling] */
// Debossed styling on both outer faces
face_styling = true;
// Groove depth for the bezel, panel outline and grip lines (mm)
groove_d = 0.4;
// Groove width (mm)
groove_w = 0.8;
// Depth of the slots and the back emblem (mm)
feature_d = 0.6;
// Bezel groove distance from the window edge (mm)
bezel_gap = 1.4;
// Panel outlines [x0, y0, x1, y1] on the upper and lower faces, and their
// corner chamfer. The lower one starts above the wordmark the base model
// already has engraved there (X 3.9-24, Y 5-10), the upper one above the
// B3D Labs logo (X 3.9-11.6, Y 3-12) (mm)
panel = [7.5, 14, 35.5, 48.5];
panel_lower = [7.5, 12, 35.5, 48.5];
panel_chamfer = 3;
// Three slots across the panel: X span, centre Ys and width (mm)
slot_x = [12, 31];
slot_ys = [33, 37.5, 42];
slot_w = 1.2;
// Grip lines either side of the panel: X spans, Y span, pitch and width (mm)
grip_x = [[2.8, 6.0], [37.0, 40.2]];
grip_y = [13, 46];
grip_pitch = 1.6;
grip_w = 0.6;
// Hexagonal emblem on the lower face: centre and outer radius (mm)
emblem_center = [21.4, 27];
emblem_r = 10.5;

/* [Logo] */
// Inlay the B3D Labs logo into the upper half's outer face
logo = true;
logo_file = "B3D_Labs.svg";
// Logo height along Y; width follows the SVG aspect ratio. Its strokes and
// gaps are ~4.8 % of it, so 9 mm keeps them ~0.43 mm, one nozzle line (mm)
logo_height = 9;
// Logo centre: at the KIA logo's height (centre of its Y 5.02-9.95), and
// like it near the left post: seen from outside, its left edge lines up
// with the KIA's outer end (X 3.92) on the lower face; 7.68 mm wide (mm)
logo_center = [7.76, 7.49];
// Cut depth: 3 layers, the same as kia_depth (mm)
logo_depth = 0.6;

/* [Branding] */
// "kia": KIA logo on the lower face, small B3D Labs logo on the upper.
// "b3d": no KIA logo (the base model's engraving is filled flush) and one
// larger B3D Labs logo on the upper face, in the lower left corner: its left and
// bottom edges where the small one's are (X 3.92, Y 3);
// the upper panel and grip lines start higher to clear it
branding = "kia"; // ["kia", "b3d"]
// Height and centre of the large logo; strokes and gaps ~0.62 mm, and
// 11.1 mm wide (mm)
brand_logo_height = 13;
brand_logo_center = [9.47, 9.5];
// Bottom Y of the upper panel and of the upper grip lines (three pitches up
// from grip_y) beside the larger logo, whose top is at Y 16 (mm)
brand_panel_y0 = 18.5;
brand_grip_y0 = 17.8;

/* [KIA Logo] */
// The base model engraves the KIA logo 0.2 mm deep in the lower face; it is
// cut this deep instead, and the "kia" part fills it flush (mm)
kia_depth = 0.6;

/* [Snap Latches] */
// Arm width along the wall (mm)
latch_w = 5;
// Arm thickness, measured outward from arm_gap off the fob cavity. 1.2 was
// too weak to click; 1.6 is ~2.4x stiffer and still flexes 1 mm at ~1.4 %
// strain across the layer lines (mm)
arm_t = 1.6;
// Gap between the arm's inner face and the fob cavity (mm)
arm_gap = 0.1;
// Z of the arm tip; the hook sits just above it. The notch is cut into the
// lower floor under the cavity's rounded edge (which starts at |Z| ~5.7);
// at -7.6 the lip over the hook was only 0.2-0.6 mm thick, now ~0.8-1 (mm)
arm_bottom = -8.45;
// Z where the arm's outer face starts its 45 deg chamfer into the upper rim (mm)
arm_root_z = 6;
// Hook protrusion into the lower rim; the lead-in is 45 deg (mm)
hook_d = 1.0;
// Flat land between the lead-in and the retaining face (mm)
hook_land = 0.2;
// Retaining face: 45-60 = pulls apart by hand. The pockets are closed to the
// outside, so 90 (positive lock) could only be opened by breaking an arm (deg)
hook_return_angle = 60;
// Side clearance between arm and pocket (mm)
latch_clearance = 0.15;
// Vertical play between hook and notch. Negative = preload: the hook rests
// on the notch's retaining face with the arm still sprung (0.1 mm here holds
// it ~0.17 mm out), so the arm pulls the seam shut, and layer rounding or
// overhang sag up to ~0.4 mm is taken up on the face instead of leaving a
// gap. A positive play smaller than a layer jammed the hooks (mm)
latch_z_play = -0.1;
// Room outward of the arm for it to flex over the hook (mm)
arm_flex = hook_d + 0.1;
// Outer skin left over the pocket; the wall is thickened outward to fit it (mm)
latch_skin = 0.8;
// Pad wall beside the pocket at each end (mm)
latch_side = 1.0;
// The arm is free of the upper wall up to this Z: 1.2 mm past the side
// windows' top (4.2), just short of the cavity's rounded edge, for a longer,
// lower-strain arm. The pad closes the slot to the outside (mm)
arm_free_z = 5.4;
// Fingernail slot beside the coupon arm, for levering it out; 0 = none (mm)
nail_w = 1.2;

/* [Hinge] */
// Top-arc apex Y, read from the STL (mm)
apex_y = 78.82;
knuckle_r = 2.5;
// X of the first knuckle; knuckles alternate lower, upper, lower (mm)
knuckle_x0 = 16;
knuckle_len = 3;
knuckle_gap = 0.4;
// How far the knuckles sink into the apex (mm)
knuckle_overlap = 0.5;
// Radial clearance around the other half's knuckles (mm)
knuckle_clearance = 0.3;
// Pin hole for a 1.75 mm filament pin (teardrop, mm)
pin_d = 1.85;
// Extra pocket width on the open-end side of the hinge latches; their arms swing in on an arc (mm)
hinge_latch_swing = 0.4;

/* [Magnets] */
mag_d = 5;
mag_h = 2;
// Pocket diameter = mag_d + mag_clear; choose with the test coupon (mm)
mag_clear = 0.2;
// Pocket depth beyond mag_h, for the glue (mm)
mag_depth_extra = 0.05;
// Lug radius around the magnet (mm)
lug_r = 3.4;
// Lug width where it joins the wall (mm)
lug_root_w = 9;
// Straight lug height from the seam before the 45 deg taper (mm)
lug_flat = 2.5;
// Side clearance of the locator tongue in magnet mode (mm)
mag_tongue_clearance = 0.15;

/* [Test Coupon] */
coupon_clearances = [0.05, 0.10, 0.15];
coupon_len = 20;
coupon_wall_h = 4;
coupon_floor_w = 6;
coupon_floor_t = 1.2;
// snap coupon: one pair per retaining-face angle
coupon_hook_angles = [90, 60, 45];
// snap coupon: wall thickness between outer face and the "cavity" (mm)
coupon_latch_wall = 1.0;
// hinge coupon: one pair per pin hole diameter
coupon_pin_ds = [1.80, 1.85, 1.90];
// magnet coupon: one pocket per clearance (pocket = mag_d + clearance)
coupon_mag_clears = [0.10, 0.20, 0.30];

/* [Display] */
// Exploded view separation distance (mm)
exploded_offset = 15;

$fn = 60;

// Crush rib centres on the tongue's outer face, ~7 mm apart and >= 1.5 mm from
// post ends. Generated from the STL (cavity offset by tongue_w, clipped to the
// thickened posts); regenerate if tongue_w, min_wall or the base model change.
rib_points = [
    [-0.96, 1.5], [-0.96, 8.5], [-0.96, 15.5],                          // left post
    [-0.96, 49.7], [0.15, 57.0], [3.99, 63.37], [8.73, 69.12],          // top arc
    [14.05, 74.31], [20.65, 77.51], [27.66, 75.42],
    [43.74, 29.13], [43.35, 21.33], [42.44, 13.59], [38.64, 6.84],      // right lower post
    [33.41, 1.05],
    [40.35, 64.36], [43.17, 58.33]                                       // right upper post
];

// Snap latches as [x, y, outward normal angle] or [x, y, angle, arm width]: a
// point on the cavity line and its wall normal. The side windows hold the
// fob's buttons, so every latch, pad included, sits on a wall post (Z = 0
// slice: left post Y 0-16.3, right lower post Y 0-30, top-arc post from Y 48.9
// on the left round to X 28, right upper post Y 57.4-64.6). Read from the
// STL; regenerate if the base model changes.
snap_latches = [
    [-0.16,  8.00, 180],        // A: left post
    [42.61, 22.15,  -4],        // B: right lower post, straight run
    [10.18, 69.54, 138],        // C: top-arc post, top-left diagonal
    [41.58, 60.97,  23, 4]      // D: right upper post, too short for latch_w
];
// On Y-aligned posts only: the swing pocket widens towards -Y
hinge_latches = [
    [-0.16,  8.00, 180],        // left post
    [42.54, 21.16,  -4]         // right lower post, straight run
];

// Magnet lugs as [x, y, outward normal angle]: magnet centres 0.5 mm + pocket
// radius off the cavity along the wall normal, on straight runs of the posts.
// Generated from the STL; regenerate if mag_d, mag_clear or the base model change.
mag_lugs = [
    [-3.23,  8.00, 180],    // left post
    [-3.13, 53.33, 174],    // left side of the top-arc post
    [45.78, 23.85,  -3],    // right lower post
    [45.06, 60.30,  15]     // right upper post
];

// Seam band keep-regions, one per wall post, stopping 0.5 mm short of each
// post end, 1 mm at the top-arc post's right end, whose window corner is
// filleted (Z = 0 slice: left post Y 0-16.3 with a 45 deg end from Y 15.3,
// right lower post Y 0-29.3, right upper post Y 57.4-64.6, top-arc post from
// Y 49.9 on the left round to an end square to the wall at ~(28.0, 75.4)).
// The ends are cut square to Y or slanted so that, out past the wall, they only
// move further onto the post. Read from the STL; regenerate if the base model
// changes.
band_keeps = [
    [[-10, 0], [5, 0], [5, 14.8], [-10, 14.8]],                  // left post
    [[25, 0], [60, 0], [60, 28.8], [25, 28.8]],                  // right lower post
    [[35, 58.8], [60, 58.8], [60, 63.8], [35, 63.8]],            // right upper post
    [[-10, 50.4], [13.2, 50.4], [31.75, 84.4], [-10, 84.4]]      // top-arc post
];

// Corner bumpers as [x, y, clip radius, joints that skip it]: a stretch of a
// band round the outer outline (Z = 5) inside a circle about a point on it.
// Bumpers above a side window stay clear of it in Z (bumper_z0). The bottom-
// left one merges with latch A's pad and the left magnet lug; the snap's
// top-left facet is latch C's pad, and the hinge's knuckles take the apex.
// Read from the STL; regenerate if the base model changes.
bumpers = [
    [-1.17,  0.0, 5.0, []],          // open end, left corner (wraps the end face)
    [33.5,   0.5, 4.5, []],          // open end, right round
    [2.7,   62.6, 3.8, []],          // left shoulder of the top-arc post
    [10.6,  72.3, 3.8, ["snap"]],    // top-left facet
    [21.0,  78.82, 4.0, ["hinge"]],  // apex
    [33.3,  71.72, 3.8, []],         // top-right facet
    [43.6,  52.0, 3.0, []]           // right shoulder, below the right upper post
];

// Z at which the side windows are closed, used to read the cavity outline
ring_probe_z = 5;

// Z of the flat outer faces (top = +face_z, bottom = -face_z), read from the STL
face_z = 10.302;

// Box round the KIA logo engraved in the lower face (X 3.92-23.99,
// Y 5.02-9.95), read from the STL
kia_box = [[3.5, 4.5], [24.5, 10.5]];

// Set true inside the coupons: latch strips use a straight wall along X
$coupon = false;

// -----------------------------------------------------------------------------
// Base 3D Model
// -----------------------------------------------------------------------------
module raw_model() {
    import("from_openscad.stl", convexity=10);
}

// The base case; without KIA branding its 0.2 mm KIA engraving is filled
// flush, by a plug 0.02 mm wider and 0.05 mm deeper than the engraving
module base_model() {
    raw_model();
    if (branding != "kia")
        translate([0, 0, -face_z])
            linear_extrude(height = 0.25) kia_2d();
}

// 2D slice profile at the Z = 0 parting plane (the four wall posts)
module parting_slice_2d() {
    projection(cut = true)
        base_model();
}

// Closed wall ring above the side windows
module ring_2d() {
    projection(cut = true)
        translate([0, 0, -ring_probe_z])
            base_model();
}

// Outer outline (convex)
module outer_2d() {
    hull() ring_2d();
}

// Fob cavity; matches the posts' inner faces at Z = 0 (the ring is still open
// at the open end here, which only adds the end slot to the cavity). The
// rounded opening removes slivers left between the ring and its hull; a delta
// offset would turn those slivers into long miter spikes.
module cavity_2d() {
    offset(r = 0.3) offset(r = -0.3)
        difference() {
            outer_2d();
            ring_2d();
        }
}

// Band of width w measured outward from the cavity
module inner_band_2d(w) {
    difference() {
        offset(delta = w) cavity_2d();
        cavity_2d();
    }
}

// Wall band reaching min_wall around each post (clipped at the open end, Y = 0).
// It overlaps the posts on purpose so the union leaves no hairline voids.
module belt_add_2d() {
    intersection() {
        inner_band_2d(min_wall);
        offset(r = belt_reach) parting_slice_2d();
        translate([-50, 0]) square([200, 200]);
    }
}

// Thickened wall at the parting plane
module wall_2d() {
    union() {
        parting_slice_2d();
        belt_add_2d();
    }
}

// Tongue footprint, optionally narrowed from its outer side by inset
module tongue_2d(inset = 0) {
    intersection() {
        wall_2d();
        inner_band_2d(tongue_w - inset);
    }
}

// Crush ribs: circles on the tongue face, clipped to a band rib_height wide
module ribs_2d(inset = 0) {
    intersection() {
        difference() {
            offset(delta = tongue_w + rib_height - inset) cavity_2d();
            offset(delta = tongue_w) cavity_2d();
        }
        wall_2d();
        for (p = rib_points) translate(p) circle(r = rib_r);
    }
}

// -----------------------------------------------------------------------------
// Generic helpers
// -----------------------------------------------------------------------------
// Extrude children from z0 for height h; the last `chamfer` mm is stepped in
// layer-sized slices with $inset growing to `chamfer` (45 deg taper).
module taper_top(z0, h, chamfer, steps = 4) {
    translate([0, 0, z0])
        linear_extrude(height = h - chamfer + 0.001)
            let($inset = 0) children();
    for (i = [1 : steps])
        translate([0, 0, z0 + h - chamfer + (i - 1) * chamfer / steps])
            linear_extrude(height = chamfer / steps + 0.001)
                let($inset = i * chamfer / steps) children();
}

// Same, but the taper is at the bottom ($inset shrinks from `chamfer` to 0)
module taper_bottom(z0, h, chamfer, steps = 4) {
    for (i = [0 : steps - 1])
        translate([0, 0, z0 + i * chamfer / steps])
            linear_extrude(height = chamfer / steps + 0.001)
                let($inset = (steps - i) * chamfer / steps) children();
    translate([0, 0, z0 + chamfer])
        linear_extrude(height = h - chamfer)
            let($inset = 0) children();
}

// Extrude children from z0 for height h in `steps` slices, $inset going
// linearly from i0 to i1 (sampled mid-slice). Any taper angle.
module ramp(z0, h, i0, i1, steps = 4) {
    if (h > 0)
        for (i = [0 : steps - 1])
            translate([0, 0, z0 + i * h / steps])
                linear_extrude(height = h / steps + 0.001)
                    let($inset = i0 + (i1 - i0) * (i + 0.5) / steps) children();
}

module below_parting() {
    translate([-50, -50, -50]) cube([150, 200, 50]);
}

module above_parting() {
    translate([-50, -50, 0]) cube([150, 200, 50]);
}

// -----------------------------------------------------------------------------
// Joint features (case)
// -----------------------------------------------------------------------------
// Outward thickening belt, full thickness for |Z| <= belt_half, then a 45 deg
// taper back to the original surface over belt_reach.
module belt() {
    H = belt_half + belt_reach;
    intersection() {
        translate([0, 0, -H])
            linear_extrude(height = 2 * H) belt_add_2d();
        hull() {
            translate([0, 0, -H])
                linear_extrude(height = 2 * H) outer_2d();
            translate([0, 0, -belt_half])
                linear_extrude(height = 2 * belt_half)
                    offset(delta = belt_reach) outer_2d();
        }
    }
}

module tongue() {
    taper_top(0, tongue_h, lead_in) tongue_2d($inset);
}

module ribs() {
    taper_top(0, tongue_h - lead_in, rib_height) ribs_2d($inset);
}

module slot(c = clearance) {
    translate([0, 0, -0.01])
        taper_bottom(0, tongue_h + slot_extra_depth + 0.01, slot_chamfer)
            offset(delta = tongue_w + c + $inset) cavity_2d();
}

// Pry notch cut into the lower half's outer shoulder on the top arc; in this
// copy it runs on out through the seam band
module pry_notch() {
    intersection() {
        translate([notch_x - notch_w / 2, 0, -notch_h])
            cube([notch_w, 200, notch_h + 0.01]);
        translate([0, 0, -notch_h - 0.01])
            linear_extrude(height = notch_h + 0.03)
                difference() {
                    offset(delta = band_off + 1) cavity_2d();
                    offset(delta = -notch_d) outer_2d();
                }
    }
}

// -----------------------------------------------------------------------------
// Snap latches
// -----------------------------------------------------------------------------
// All latch features are strips between two offsets of the fob cavity (a < b,
// outward positive), cut to a box around the latch. In the coupons ($coupon)
// the wall runs along X with its outer face at Y = 0 and the cavity line at
// Y = coupon_latch_wall, and the latch is centred on X = 0.
//
// Z layout (assembled): arm from the upper rim down to arm_bottom, free of the
// upper wall below arm_free_z; hook = 45 deg lead-in, land, retaining face at
// hook_top; lower rim pocket down to arm_bottom - 0.2 with a notch behind the
// hook. On the case the posts are too thin to hold the pocket, so both halves
// get a pad that thickens the wall outward to pad_t; the pocket stops
// latch_skin short of its outer face.

hook_top = arm_bottom + hook_d + hook_land;
pocket_bottom = arm_bottom - 0.2;
// Outer face of the pocket and of the pad, from the cavity line
pocket_outer = arm_gap + arm_t + arm_flex;
pad_t = pocket_outer + latch_skin;
// The pad is full thickness for |Z| <= pad_z (just past the fob cavity), then
// chamfered 45 deg into the top and bottom faces
pad_z = 8.7;

// Height of the retaining face for a given angle (0 = flat, positive lock)
function return_h(ang) = ang >= 90 ? 0 : hook_d / tan(ang);

// Arm width of latch l
function latch_width(l) = len(l) > 3 ? l[3] : latch_w;

// Pocket shift along the wall that widens it by `swing` towards -Y only; the
// wall tangent's Y component is cos(angle)
function swing_shift(l, swing) = -swing / 2 * ($coupon || cos(l[2]) >= 0 ? 1 : -1);

// Latch l = [x, y, angle(, w)]. Its features are built in a local frame
// (origin on the cavity line, +X = outward normal, +Y = counter-clockwise
// along the wall) and placed once in 3D: a box rotated in 2D gets its corners
// snapped differently in every extruded slice and leaves non-manifold slivers.
module latch_frame(l) {
    if ($coupon)
        children();
    else
        translate([l[0], l[1], 0]) rotate([0, 0, l[2]]) children();
}

// Strip in the latch frame, w wide along the wall, moved `shift` along it
module latch_strip_2d(l, a, b, w, shift = 0) {
    intersection() {
        if ($coupon)
            translate([-50, coupon_latch_wall - b]) square([100, b - a]);
        else
            rotate(-l[2]) translate([-l[0], -l[1]])
                difference() {
                    offset(delta = b) cavity_2d();
                    offset(delta = a) cavity_2d();
                }
        if ($coupon)
            translate([shift - w / 2, -20]) square([w, 40]);
        else
            translate([-10, shift - w / 2]) square([20, w]);
    }
}

module hook_2d(l) {
    latch_strip_2d(l, arm_gap - hook_d + $inset, arm_gap + 0.01, latch_width(l));
}

// Arm with hook, added to the upper half
module latch_arm(l, ang = hook_return_angle) latch_frame(l) {
    w = latch_width(l);
    translate([0, 0, arm_bottom])
        linear_extrude(height = arm_root_z - arm_bottom)
            latch_strip_2d(l, arm_gap, arm_gap + arm_t, w);
    // Outer face chamfered 45 deg into the rim
    ramp(arm_root_z, arm_t, 0, arm_t)
        latch_strip_2d(l, arm_gap, arm_gap + arm_t - $inset, w);
    ramp(arm_bottom, hook_d, hook_d, 0) hook_2d(l);
    translate([0, 0, arm_bottom + hook_d])
        linear_extrude(height = hook_land + 0.001) let($inset = 0) hook_2d(l);
    ramp(hook_top, return_h(ang), 0, hook_d) hook_2d(l);
}

// Wall pad around a latch, both halves (clip to the half). It starts 0.2 mm
// inside the wall (posts are >= 0.68 mm thick): a face on the cavity line
// would nearly coincide with the wall's inner face and leave slivers. Beyond
// |Z| = pad_z it reaches 2 mm into the face plates so the chamfer meets the
// rounded edge.
module latch_pad(l, swing = 0) latch_frame(l) {
    w = latch_width(l) + 2 * (latch_clearance + latch_side) + swing;
    s = swing_shift(l, swing);
    translate([0, 0, -pad_z])
        linear_extrude(height = 2 * pad_z)
            latch_strip_2d(l, 0.2, pad_t, w, s);
    for (m = [0, 1]) mirror([0, 0, m])
        ramp(pad_z - 0.001, face_z - pad_z + 0.002, 0, face_z - pad_z, steps = 8)
            latch_strip_2d(l, -2, pad_t - $inset, w, s);
}

// Slot freeing the arm from the upper wall between the seam and arm_free_z
module latch_slot(l) latch_frame(l) {
    translate([0, 0, -0.01])
        linear_extrude(height = arm_free_z + 0.01)
            latch_strip_2d(l, arm_gap - latch_clearance, pocket_outer,
                           latch_width(l) + 2 * latch_clearance);
}

// Pocket and hook notch, cut from the lower half. `swing` widens the pocket
// towards -Y (the open end) for arms that close on a hinge arc. The coupon's
// pocket is open to the outside, with a nail slot for levering the arm out.
module latch_pocket(l, swing = 0, ang = hook_return_angle) latch_frame(l) {
    w = latch_width(l) + 2 * latch_clearance + swing;
    s = swing_shift(l, swing);
    // A flat (90 deg) face can't take preload: give it play instead
    notch_top = hook_top + (ang >= 90 ? max(latch_z_play, 0.1) : latch_z_play);
    translate([0, 0, pocket_bottom])
        linear_extrude(height = -pocket_bottom + 0.01)
            latch_strip_2d(l, arm_gap - latch_clearance, $coupon ? 5 : pocket_outer, w, s);
    translate([0, 0, pocket_bottom])
        linear_extrude(height = notch_top - pocket_bottom)
            latch_strip_2d(l, arm_gap - hook_d - 0.1, arm_gap, w, s);
    ramp(notch_top, return_h(ang), 0, hook_d + 0.1)
        latch_strip_2d(l, arm_gap - hook_d - 0.1 + $inset, arm_gap, w, s);
    if ($coupon && nail_w > 0)
        translate([0, 0, pocket_bottom])
            linear_extrude(height = -pocket_bottom + 0.01)
                latch_strip_2d(l, arm_gap - hook_d - 0.15, 5, nail_w + 0.2,
                               s + (w + nail_w) / 2 - 0.1);
}

// -----------------------------------------------------------------------------
// Hinge
// -----------------------------------------------------------------------------
// Axis along X at Z = 0, just outside the top-arc apex. Knuckles 0 and 2 belong
// to the lower half, knuckle 1 to the upper. Each knuckle's web is a hull down
// to a line inside the wall, tangent to the knuckle at 45 deg, clipped to its
// own half: a web crossing Z = 0 would sweep into the other half on opening.

hinge_axis_y = apex_y + knuckle_r - knuckle_overlap;
hinge_web_y = 75.5;     // inside the top-arc wall over the knuckle span
hinge_len = 3 * knuckle_len + 2 * knuckle_gap;

function knuckle_x(i) = knuckle_x0 + i * (knuckle_len + knuckle_gap);

module x_cylinder(x, y, r, h) {
    translate([x, y, 0]) rotate([0, 90, 0]) cylinder(r = r, h = h);
}

// s = -1 lower, +1 upper
module knuckle(i, s, ax_y = hinge_axis_y, web_y = hinge_web_y, x0 = knuckle_x0) {
    x = x0 + i * (knuckle_len + knuckle_gap);
    x_cylinder(x, ax_y, knuckle_r, knuckle_len);
    difference() {
        intersection() {
            hull() {
                x_cylinder(x, ax_y, knuckle_r, knuckle_len);
                translate([x, web_y, s * (ax_y - web_y + knuckle_r * sqrt(2))])
                    cube([knuckle_len, 0.01, 0.01], center = false);
            }
            if (s < 0) below_parting(); else above_parting();
        }
        if (!$coupon)
            translate([0, 0, -20]) linear_extrude(height = 40) cavity_2d();
    }
}

module knuckle_clearance(i, ax_y = hinge_axis_y, x0 = knuckle_x0) {
    x_cylinder(x0 + i * (knuckle_len + knuckle_gap) - knuckle_gap / 2, ax_y,
               knuckle_r + knuckle_clearance, knuckle_len + knuckle_gap);
}

// Teardrop pin hole; tip_up = true for a part printed as modelled (lower),
// false for one printed flipped (upper)
module pin_hole(d = pin_d, tip_up = true, ax_y = hinge_axis_y, x0 = knuckle_x0) {
    translate([x0 - 1, ax_y, 0])
        rotate([0, 90, 0])
            linear_extrude(height = hinge_len + 2)
                rotate(tip_up ? 180 : 0)
                    hull() {
                        circle(d = d);
                        translate([d / 2 * sqrt(2), 0]) square(0.01, center = true);
                    }
}

// -----------------------------------------------------------------------------
// Magnet lugs
// -----------------------------------------------------------------------------
mag_pocket_r = (mag_d + mag_clear) / 2;
// Magnet centre back to the cavity line (matches how mag_lugs were placed)
mag_root = (mag_d + 0.15) / 2 + 0.5;

// Lug footprint, local +X = outward wall normal
module lug_2d(L) {
    translate([L[0], L[1]]) rotate(L[2])
        hull() {
            circle(r = lug_r);
            translate([-mag_root - 1, -lug_root_w / 2]) square([1, lug_root_w]);
        }
}

// Lug from the seam to +-lug_flat, then a 45 deg taper back to the wall line
// so it prints without supports. s = -1 lower, +1 upper.
module lug(L, s) {
    drop = mag_root + lug_r;
    difference() {
        hull() {
            translate([0, 0, s < 0 ? -lug_flat : 0])
                linear_extrude(height = lug_flat) lug_2d(L);
            translate([L[0], L[1], s * (lug_flat + drop)]) rotate(L[2])
                translate([-mag_root, -lug_root_w / 2, 0]) cube([0.01, lug_root_w, 0.01]);
        }
        translate([0, 0, -20]) linear_extrude(height = 40) cavity_2d();
    }
}

module mag_pocket(L, s) {
    h = mag_h + mag_depth_extra;
    translate([L[0], L[1], s < 0 ? -h : -0.01])
        cylinder(r = mag_pocket_r, h = h + 0.01);
}

// Polarity dot on the lower lug's outer face: glue every lower magnet the same
// way up, every upper magnet the other way up
module polarity_dot(L) {
    translate([L[0], L[1], -1.2]) rotate(L[2])
        translate([lug_r - 0.3, 0, 0]) rotate([0, 90, 0]) cylinder(d = 1.2, h = 1);
}

// The locator tongue and slot stop short of the lugs; the magnet pockets
// reach into their band
module lug_zones() {
    translate([0, 0, -5]) linear_extrude(height = 10)
        for (L = mag_lugs) offset(r = 0.5) lug_2d(L);
}

// -----------------------------------------------------------------------------
// Rugged styling
// -----------------------------------------------------------------------------
// Latches of the current joint, and the extra pocket width they get
function joint_latches() = joint_style == "snap" ? snap_latches
                         : joint_style == "hinge" ? hinge_latches : [];
function joint_swing() = joint_style == "hinge" ? hinge_latch_swing : 0;

// Whether bumper b is left out for the current joint
function skipped(b) = len([for (j = b[3]) if (j == joint_style) 1]) > 0;

// Footprints of the grey blocks that cross the seam: latch pads (their span
// along the wall) and magnet lugs
module block_2d() {
    for (l = joint_latches())
        translate([l[0], l[1]]) rotate(l[2])
            translate([-10, swing_shift(l, joint_swing())
                            - (latch_width(l) + 2 * (latch_clearance + latch_side)
                               + joint_swing()) / 2])
                square([20, latch_width(l) + 2 * (latch_clearance + latch_side)
                            + joint_swing()]);
    if (joint_style == "magnet")
        for (L = mag_lugs) lug_2d(L);
}

// Where the seam band may run: the wall posts, clear of the grey blocks, and
// on the hinge not across the knuckle span
module band_keep_2d() {
    difference() {
        union() for (k = band_keeps) polygon(k);
        offset(delta = 2 * accent_margin) block_2d();
        if (joint_style == "hinge")
            translate([knuckle_x0 - hinge_band_gap, 70])
                square([hinge_len + 2 * hinge_band_gap, 30]);
    }
}

// Closed ring round the cavity; the band is this ring, clipped to the posts.
// Its inner edge is a rounded offset, so its corners stay off the miter lines
// of the joints' own delta offsets (belt, tongue, slot)
module band_ring_2d(inset = 0) {
    difference() {
        offset(delta = band_off - inset) cavity_2d();
        offset(r = 0.3) cavity_2d();
    }
}

// Upper half's seam band: full depth up to band_h, then 45 deg back into the
// wall. It starts below the seam; the caller clips it to the half. The ring's
// slices are stacked first and clipped to the posts once: clipping each slice
// leaves its own end face, and their 0.001 mm overlaps degenerate where an end
// crosses the wall.
band_taper = band_off - band_taper_to;

module band() {
    intersection() {
        union() {
            translate([0, 0, -0.5])
                linear_extrude(height = band_h + 0.5 + 0.001) band_ring_2d();
            ramp(band_h, band_taper, 0, band_taper, steps = 8) band_ring_2d($inset);
        }
        translate([0, 0, -1])
            linear_extrude(height = band_h + band_taper + 2) band_keep_2d();
    }
}

// Bumper footprint: a stretch of a band round the outer outline, reaching
// bumper_in inside it to fill the rounded face edge, cut to a circle
module bumper_2d(b) {
    offset(r = bumper_round) offset(delta = -bumper_round)
        intersection() {
            difference() {
                offset(delta = bumper_p) outer_2d();
                offset(delta = -bumper_in) outer_2d();
            }
            translate([b[0], b[1]]) circle(r = b[2]);
        }
}

// Upper half's bumpers, from bumper_z0 to the outer face (flush, so the half
// still prints flat), kept out of the fob cavity footprint up to |Z| 8.7
module bumpers() {
    difference() {
        translate([0, 0, bumper_z0])
            linear_extrude(height = face_z - bumper_z0)
                for (b = bumpers) if (!skipped(b)) bumper_2d(b);
        translate([0, 0, -1]) linear_extrude(height = 9.7) cavity_2d();
    }
}

// Rugged additions to the upper half; mirror([0, 0, 1]) gives the lower's.
// Joints add them inside their union, before their cuts.
module rugged_add() {
    intersection() {
        band();
        above_parting();
    }
    bumpers();
}

// Volume coloured as accent: the band from band_in out, cut accent_margin past
// its ends and top so no face coincides with one of the band's; that still
// stops accent_margin short of the grey blocks. It also takes the wall behind
// the band from band_in out. Its inner edge is a rounded offset: a delta
// offset puts its corners on the miter lines the band's own triangulation
// uses, and a vertical edge that pierces a face exactly on an edge degenerates.
accent_zt = band_h + band_taper + accent_margin;

module accent_zone() {
    translate([0, 0, -accent_zt])
        linear_extrude(height = 2 * accent_zt)
            intersection() {
                difference() {
                    offset(delta = band_off + 1) cavity_2d();
                    offset(r = band_in) cavity_2d();
                }
                offset(delta = accent_margin) band_keep_2d();
            }
}

// Outer face of a half (s = 1 upper, -1 lower) just inside its plane: the
// flat face, with the button window as a hole
module face_2d(s) {
    projection(cut = true)
        translate([0, 0, -s * (face_z - 0.02)])
            base_model();
}

// The button window in a face, without the slivers between face and hull
module window_2d(s) {
    intersection() {
        offset(r = 0.3) offset(r = -0.3)
            difference() {
                hull() face_2d(s);
                face_2d(s);
            }
        translate([12, 48]) square([30, 28]);
    }
}

// Groove of width groove_w along the outline of children()
module outline_groove_2d() {
    difference() {
        offset(delta = groove_w / 2) children();
        offset(delta = -groove_w / 2) children();
    }
}

module panel_2d(p) {
    c = panel_chamfer;
    polygon([[p[0] + c, p[1]], [p[2] - c, p[1]],
             [p[2], p[1] + c], [p[2], p[3] - c],
             [p[2] - c, p[3]], [p[0] + c, p[3]],
             [p[0], p[3] - c], [p[0], p[1] + c]]);
}

// Shallow grooves on either face: window bezel, panel outline, grip lines,
// kept 1 mm inside the flat face
module grooves_2d(s) {
    raised = s > 0 && branding == "b3d"; // clear of the larger logo
    upper_panel = raised ? [panel[0], brand_panel_y0, panel[2], panel[3]] : panel;
    intersection() {
        union() {
            outline_groove_2d() offset(r = bezel_gap + groove_w / 2) window_2d(s);
            outline_groove_2d() panel_2d(s > 0 ? upper_panel : panel_lower);
            for (g = grip_x, y = [raised ? brand_grip_y0 : grip_y[0] : grip_pitch : grip_y[1]])
                translate([g[0], y - grip_w / 2]) square([g[1] - g[0], grip_w]);
        }
        offset(delta = -1) face_2d(s);
    }
}

// Three rounded slots across the upper face's panel
module slots_2d() {
    for (y = slot_ys)
        hull() for (x = [slot_x[0] + slot_w / 2, slot_x[1] - slot_w / 2])
            translate([x, y]) circle(d = slot_w);
}

// Lower face's emblem: a pointed-top hexagon frame, an inner hexagon ring and
// a keyhole
module emblem_2d() {
    translate(emblem_center) {
        rotate(30) {
            difference() {
                circle(r = emblem_r, $fn = 6);
                circle(r = emblem_r - 1.2, $fn = 6);
            }
            difference() {
                circle(r = emblem_r - 2.6, $fn = 6);
                circle(r = emblem_r - 3.4, $fn = 6);
            }
        }
        translate([0, 1.2]) circle(r = 2);
        polygon([[-0.9, 0.5], [0.9, 0.5], [1.6, -3.8], [-1.6, -3.8]]);
    }
}

// Cut children (2D) depth d into the outer face of half s
module face_cut(s, d) {
    translate([0, 0, s > 0 ? face_z - d : -face_z - 0.01])
        linear_extrude(height = d + 0.01) children();
}

module face_styling_cut(s) {
    face_cut(s, groove_d) grooves_2d(s);
    face_cut(s, feature_d)
        if (s > 0) slots_2d(); else emblem_2d();
}

// Body or accent of a half
module colour_split(which) {
    if (which == "body")
        difference() {
            children();
            accent_zone();
        }
    else if (which == "accent")
        intersection() {
            children();
            accent_zone();
        }
    else
        children();
}

// -----------------------------------------------------------------------------
// Lower Part (Z <= 0)
// -----------------------------------------------------------------------------
module lower_half_flat() {
    intersection() {
        base_model();
        below_parting();
    }
}

module lower_half_press_fit() {
    difference() {
        union() {
            lower_half_flat();
            intersection() {
                belt();
                below_parting();
            }
            tongue();
            ribs();
        }
        pry_notch();
    }
}

module lower_half_snap() {
    difference() {
        union() {
            lower_half_flat();
            intersection() {
                for (l = snap_latches) latch_pad(l);
                below_parting();
            }
            mirror([0, 0, 1]) rugged_add();
        }
        for (l = snap_latches) latch_pocket(l);
    }
}

module lower_half_hinge() {
    difference() {
        union() {
            lower_half_flat();
            knuckle(0, -1);
            knuckle(2, -1);
            intersection() {
                for (l = hinge_latches) latch_pad(l, hinge_latch_swing);
                below_parting();
            }
            mirror([0, 0, 1]) rugged_add();
        }
        knuckle_clearance(1);
        pin_hole(tip_up = true);
        for (l = hinge_latches) latch_pocket(l, hinge_latch_swing);
    }
}

module lower_half_magnet() {
    difference() {
        union() {
            lower_half_flat();
            intersection() {
                belt();
                below_parting();
            }
            difference() {
                tongue();
                lug_zones();
            }
            for (L = mag_lugs) lug(L, -1);
            mirror([0, 0, 1]) rugged_add();
        }
        pry_notch();
        for (L = mag_lugs) {
            mag_pocket(L, -1);
            polarity_dot(L);
        }
    }
}

// KIA logo outline: the holes the engraving leaves in the lower face, 0.1 mm
// inside it, grown 0.02 mm (rounded) so the deeper cut never shares a wall
// with the engraving
module kia_2d() {
    offset(r = 0.02)
        difference() {
            translate(kia_box[0]) square(kia_box[1] - kia_box[0]);
            projection(cut = true)
                translate([0, 0, face_z - 0.1])
                    raw_model();
        }
}

// KIA logo cut kia_depth into the lower face
module kia_cut() {
    translate([0, 0, -face_z - 0.01])
        linear_extrude(height = kia_depth + 0.01) kia_2d();
}

// Flush inlay that fills kia_cut()
module kia_inlay() {
    translate([0, 0, -face_z])
        linear_extrude(height = kia_depth) kia_2d();
}

module lower_all() {
    difference() {
        if (joint_style == "press_fit") {
            lower_half_press_fit();
        } else if (joint_style == "snap") {
            lower_half_snap();
        } else if (joint_style == "hinge") {
            lower_half_hinge();
        } else if (joint_style == "magnet") {
            lower_half_magnet();
        } else {
            lower_half_flat();
        }
        if (face_styling) face_styling_cut(-1);
        if (branding == "kia") kia_cut();
    }
}

// Body, accent or whole lower half, or its KIA logo inlay ("kia")
module part_lower(which = colour_part) {
    if (which == "kia") {
        if (branding == "kia") kia_inlay();
    } else
        colour_split(which) lower_all();
}

// -----------------------------------------------------------------------------
// Upper Part (Z >= 0)
// -----------------------------------------------------------------------------
module upper_half_flat() {
    intersection() {
        base_model();
        above_parting();
    }
}

module upper_half_press_fit() {
    difference() {
        union() {
            upper_half_flat();
            intersection() {
                belt();
                above_parting();
            }
        }
        slot();
    }
}

// B3D Labs logo outline on the upper face
module logo_2d() {
    big = branding == "b3d";
    translate(big ? brand_logo_center : logo_center)
        resize([0, big ? brand_logo_height : logo_height], auto = true)
            import(logo_file, center = true);
}

// Logo cut logo_depth into the flat outer face (Z = top of the model)
module logo_cut() {
    translate([0, 0, face_z - logo_depth])
        linear_extrude(height = logo_depth + 0.01) logo_2d();
}

// Flush inlay that fills logo_cut()
module logo_inlay() {
    translate([0, 0, face_z - logo_depth])
        linear_extrude(height = logo_depth) logo_2d();
}

// Upper half with wall pads, arm slots and arms for latches ls
module upper_with_latches(ls, swing = 0) {
    union() {
        difference() {
            union() {
                upper_half_flat();
                intersection() {
                    for (l = ls) latch_pad(l, swing);
                    above_parting();
                }
                rugged_add();
            }
            for (l = ls) latch_slot(l);
        }
        for (l = ls) latch_arm(l);
    }
}

module upper_half_snap() {
    upper_with_latches(snap_latches);
}

module upper_half_hinge() {
    difference() {
        union() {
            upper_with_latches(hinge_latches, hinge_latch_swing);
            knuckle(1, 1);
        }
        knuckle_clearance(0);
        knuckle_clearance(2);
        pin_hole(tip_up = false);
    }
}

module upper_half_magnet() {
    difference() {
        union() {
            upper_half_flat();
            intersection() {
                belt();
                above_parting();
            }
            for (L = mag_lugs) lug(L, 1);
            rugged_add();
        }
        difference() {
            slot(mag_tongue_clearance);
            lug_zones();
        }
        for (L = mag_lugs) mag_pocket(L, 1);
    }
}

module upper_all() {
    difference() {
        if (joint_style == "press_fit") {
            upper_half_press_fit();
        } else if (joint_style == "snap") {
            upper_half_snap();
        } else if (joint_style == "hinge") {
            upper_half_hinge();
        } else if (joint_style == "magnet") {
            upper_half_magnet();
        } else {
            upper_half_flat();
        }
        if (logo) logo_cut();
        if (face_styling) face_styling_cut(1);
    }
}

// Body, accent or whole upper half, or its B3D Labs logo inlay ("kia")
module part_upper(which = colour_part) {
    if (which == "kia") {
        if (logo) logo_inlay();
    } else
        colour_split(which) upper_all();
}

// -----------------------------------------------------------------------------
// Test Coupon
// -----------------------------------------------------------------------------
// Straight 20 mm section of the joint: one lower and one upper per clearance,
// both laid out outer face down. The wall runs along X; the cavity side is +Y.
// Uppers are engraved with the clearance in hundredths (05 / 10 / 15).

// Lower: floor + wall with the tongue and ribs on top, wall top at Z = 0
module coupon_lower() {
    translate([0, 0, coupon_wall_h])
    union() {
        translate([0, 0, -coupon_wall_h])
            cube([coupon_len, min_wall, coupon_wall_h]);
        translate([0, 0, -coupon_wall_h])
            cube([coupon_len, coupon_floor_w, coupon_floor_t]);
        // Tongue: inner tongue_w of the wall
        taper_top(0, tongue_h, lead_in)
            translate([0, min_wall - tongue_w + $inset])
                square([coupon_len, tongue_w - $inset]);
        // Ribs on the tongue's outer face
        taper_top(0, tongue_h - lead_in, rib_height)
            for (x = [4 : 6 : coupon_len - 4])
                intersection() {
                    translate([x, min_wall - tongue_w]) circle(r = rib_r);
                    translate([x - rib_r, min_wall - tongue_w - rib_height + $inset])
                        square([2 * rib_r, rib_height - $inset]);
                }
    }
}

// Upper: floor + wall with the slot, printed slot up
module coupon_upper(c) {
    translate([0, 0, coupon_wall_h])
    difference() {
        union() {
            translate([0, 0, -coupon_wall_h])
                cube([coupon_len, min_wall, coupon_wall_h]);
            translate([0, 0, -coupon_wall_h])
                cube([coupon_len, coupon_floor_w, coupon_floor_t]);
        }
        // Slot, chamfered mouth at the top
        mirror([0, 0, 1])
            translate([0, 0, -0.01])
                taper_bottom(0, tongue_h + slot_extra_depth + 0.01, slot_chamfer)
                    translate([-1, min_wall - tongue_w - c - $inset])
                        square([coupon_len + 2, tongue_w + c + $inset + 1]);
        // Clearance label on the floor's inner face
        translate([coupon_len / 2, min_wall + (coupon_floor_w - min_wall) / 2,
                   -coupon_wall_h + coupon_floor_t - 0.4])
            linear_extrude(height = 1)
                text(str(round(c * 100) < 10 ? "0" : "", round(c * 100)),
                     size = 3, halign = "center", valign = "center");
    }
}

module part_coupon_press_fit() {
    for (i = [0 : len(coupon_clearances) - 1]) {
        translate([0, i * (coupon_floor_w + 4), 0])
            coupon_lower();
        translate([coupon_len + 5, i * (coupon_floor_w + 4), 0])
            coupon_upper(coupon_clearances[i]);
    }
}

// Snap: straight 14 mm wall section, rim and end posts as on the case. Modelled
// assembled (seam at Z = 0), then laid out for printing; the lower carries the
// retaining-face angle engraved on its rim.
// Lower block: 1.2 mm floor under the pocket, up to the side windows' bottom
coupon_snap_base = pocket_bottom - 1.2;
// Upper block: from the arm's free length up, 4.8 mm tall
coupon_snap_top = arm_free_z + 4.8;

module coupon_snap_lower(ang) {
    translate([0, 0, -coupon_snap_base])
    difference() {
        union() {
            translate([-7, 0, coupon_snap_base])
                cube([14, 6, -4.2 - coupon_snap_base]);
            for (x = [-7, 5]) translate([x, 0, -4.21]) cube([2, 1.7, 4.21]);
        }
        let($coupon = true) latch_pocket([0, 0, 0], 0, ang);
        translate([0, 4.2, -4.6])
            linear_extrude(height = 1)
                text(str(ang), size = 1.8, halign = "center", valign = "center");
    }
}

module coupon_snap_upper(ang) {
    translate([0, 0, coupon_snap_top])
    mirror([0, 0, 1])
    union() {
        translate([-7, 0, arm_free_z]) cube([14, 6, coupon_snap_top - arm_free_z]);
        for (x = [-7, 5]) translate([x, 0, 0]) cube([2, 1.7, arm_free_z + 0.01]);
        let($coupon = true) latch_arm([0, 0, 0], ang);
    }
}

// Hinge: two blocks with the case's knuckles; the lower carries pin_d
coupon_hinge_ax = 6 + knuckle_r - knuckle_overlap;

module coupon_hinge_lower(d) {
    translate([0, 0, 7])
    let($coupon = true)
    difference() {
        union() {
            translate([-1, 0, -7]) cube([hinge_len + 2, 6, 7]);
            knuckle(0, -1, coupon_hinge_ax, 5, 0);
            knuckle(2, -1, coupon_hinge_ax, 5, 0);
        }
        knuckle_clearance(1, coupon_hinge_ax, 0);
        pin_hole(d, true, coupon_hinge_ax, 0);
        translate([hinge_len / 2, 2.2, -0.4])
            linear_extrude(height = 1)
                text(str(d), size = 1.6, halign = "center", valign = "center");
    }
}

module coupon_hinge_upper(d) {
    translate([0, 0, 7])
    mirror([0, 0, 1])
    let($coupon = true)
    difference() {
        union() {
            translate([-1, 0, 0]) cube([hinge_len + 2, 6, 7]);
            knuckle(1, 1, coupon_hinge_ax, 5, 0);
        }
        knuckle_clearance(0, coupon_hinge_ax, 0);
        knuckle_clearance(2, coupon_hinge_ax, 0);
        pin_hole(d, false, coupon_hinge_ax, 0);
    }
}

// Magnet: one pocket per clearance, engraved in hundredths (10 = 5.10 mm)
module coupon_magnet(c) {
    floor_t = 1.2;
    difference() {
        cube([9, 13, floor_t + mag_h]);
        translate([4.5, 4.5, floor_t - mag_depth_extra])
            cylinder(d = mag_d + c, h = mag_h + 1);
        translate([4.5, 10.5, floor_t + mag_h - 0.4])
            linear_extrude(height = 1)
                text(str(round(c * 100)), size = 2.5, halign = "center", valign = "center");
    }
}

module part_coupon() {
    if (joint_style == "snap") {
        for (i = [0 : len(coupon_hook_angles) - 1]) {
            translate([i * 18, 0, 0]) coupon_snap_lower(coupon_hook_angles[i]);
            translate([i * 18, 10, 0]) coupon_snap_upper(coupon_hook_angles[i]);
        }
    } else if (joint_style == "hinge") {
        for (i = [0 : len(coupon_pin_ds) - 1]) {
            translate([i * 16, 0, 0]) coupon_hinge_lower(coupon_pin_ds[i]);
            translate([i * 16, 14, 0]) coupon_hinge_upper(coupon_pin_ds[i]);
        }
    } else if (joint_style == "magnet") {
        for (i = [0 : len(coupon_mag_clears) - 1])
            translate([i * 12, 0, 0]) coupon_magnet(coupon_mag_clears[i]);
    } else {
        part_coupon_press_fit();
    }
}

// -----------------------------------------------------------------------------
// Assembly and Display Logic
// -----------------------------------------------------------------------------
if (part == "upper") {
    part_upper();
} else if (part == "lower") {
    part_lower();
} else if (part == "coupon") {
    part_coupon();
} else {
    // Assembled or exploded view (lower on the bed, upper lifted), grey body,
    // orange accent and logos
    for (h = [0, 1])
        translate([0, 0, part == "exploded" ? h * exploded_offset : 0])
            for (w = ["body", "accent", "kia"])
                color(w == "body" ? [0.36, 0.38, 0.41, 1.0] : [0.95, 0.45, 0.10, 1.0])
                    if (h == 0) part_lower(w); else part_upper(w);
}
