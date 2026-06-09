/*
 * OpenSCAD I3 Mega Direct Drive Mount
 * Licenced under CC BY-SA 4.0
 * By: TSnoad
 * https://github.com/tsnoad/TBC
 * https://hackaday.io/project/TBC
 * https://printables.com/TBC
 */


// include <I3 Mega Direct Drive Mk1.scad>;
include <I3 Mega Direct Drive Mk2.scad>;

$fn = 36;

// Set the camera - so we can automatically render some screenshots
$vpt = [0,0,-20];
$vpr = [90,0,-90];
$vpd = 650;

*/* make image 'I3_Mega_Direct_Drive_Comparison' */ rotate([90,0,0]) {
    translate([0,-28,0]) {
        i3_dd_mount_mk2();
        align_extruder() extruder_placeholder();
        translate([0,20+40+1/2,0]+[0,28,0]) top_frame_placeholder(75);
        xcar_placeholder();
        translate([0,0,19]) rotate([-90,0,0]) {
            translate([0,0,-15.5+7.5]) pushfitting();
            color("blue") let($fn=$fn*4) rotate([0,0,-90]) wire_straight(2,7) wire_corner(2,align_extruder_bend_r-25,align_extruder_bend_a);
        }
    }

    translate([0,-78,-120]) {
        translate(-stepper_xyz+stepper_xyz_mk0) extruder_placeholder();
        import("I3 Mega Direct Drive Mk1.stl");
        xcar_placeholder();

        translate([0,20+40+1/2,0]+[0,78,0]) top_frame_placeholder(75);

        translate([0,0,19]) rotate([-90,0,0]) {
            translate([0,0,-15.5+7.5]) pushfitting();
            color("blue") cylinder_bev(2,40);
        }
    }

    translate([0,0,120]) {
        xcar_placeholder();

        translate([0,20+40+1/2,0]) top_frame_placeholder(75);

        translate([0,0,19]) rotate([-90,0,0]) {
            translate([0,0,-15.5+7.5]) pushfitting();
            // let($fn=$fn*4) rotate([0,0,-90]) wire_corner(2,align_extruder_bend_r,align_extruder_bend_a);
        }
    }
}
