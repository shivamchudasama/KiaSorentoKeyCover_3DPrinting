// Key Case for the Sorento fob - snap-latch joint, rugged styling, B3D Labs branding
// Thin wrapper: all geometry and parameters live in the master source,
// ../Original/split_rugged.scad.
// Edit them there; this file only fixes joint_style and branding (no KIA
// logo, large B3D Labs logo).
// Pick the part and colour here, or on the command line with
// -D 'part="upper"' -D 'colour_part="kia"' ("kia" is the logo inlay's slot:
// here the B3D Labs logo on the upper half, and nothing on the lower).

include <../Original/split_rugged.scad>

/* [Render Options] */
part = "assembly"; // ["assembly", "exploded", "upper", "lower", "coupon"]
joint_style = "snap";
branding = "b3d";
colour_part = "all"; // ["all", "body", "accent", "kia"]
