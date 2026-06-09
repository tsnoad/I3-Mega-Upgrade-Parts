/*
 * OpenSCAD I3 Mega Direct Drive Mount
 * Licenced under CC BY-SA 4.0
 * By: TSnoad
 * https://github.com/tsnoad/TBC
 * https://hackaday.io/project/TBC
 * https://printables.com/TBC
 */

include <OpenSCAD-Helper-Library/common_params_and_modules.scad>;
include <OpenSCAD-Helper-Library/component_shared_modules.scad>;
include <I3 Mega Placeholders.scad>;

$fn = 36;


xcar_screw_xyz = [18,24,0]/2;

xcar_screw_top_trans = vec_to_array([0,37-3-7,0],2)+list_x_to_vec([-1,1]*xcar_screw_xyz.x);
xcar_screw_btm_trans = vec_to_array([0,-xcar_screw_xyz.y*2,0],2)+xcar_screw_top_trans;

xcar_screw_trans = xcar_screw_top_trans;

xcar_m3_screw_trans = vec_to_array([0,37-3,0],2)+list_x_to_vec([-1,1]*10/2);

stepper_xyz_mk0 = [6.2,max(
    // (42+2*16)/2+10,
    // 42/2+clr_close+26+(7.5/2+clr_close+w2),
    37+2+clr_loose+42/2
),0];

stepper_xyz = stepper_xyz_mk0+[0,20,0];

stepper_screw_trans = vec_to_array(stepper_xyz,4)+xyz_to_trans([1,1,0]*31/2);

bracket_hgt = 19-13/2;
// bracket_hgt = 2;

side_w = w6+2;
// side_w = 0;


align_extruder_bend_r = 130-15;
align_extruder_translate_to_bend_axis = stepper_xyz*ident_xyz(0,-1,0)+[0,42/2,0]-[0,0,19]+[0,0,align_extruder_bend_r];
align_extruder_bend_a = asin(abs(align_extruder_translate_to_bend_axis.y)/align_extruder_bend_r);


*/* make 'I3_Mega_Direct_Drive_Mk2' */ rotate([0,180,0]) rotate([align_extruder_bend_a,0,0]) i3_dd_mount_mk2();
*/* make 'I3_Mega_Direct_Drive_Mk2_organic_brim' */ rotate([0,180,0]) rotate([align_extruder_bend_a,0,0]) union() {
    i3_dd_mount_mk2();

    difference() {
        align_extruder() mirror([1,0,0]) translate([0,10,bracket_hgt-0.2]) cylinder_bev(4+clr_loose+w6-bev_m,0.2,0,0,xyz_to_trans([36,10,0]/2,gravity_top)-outset_to_trans(4));

        for(it=xcar_screw_top_trans) {
            cylinder_bev_co_through(3.75+bev_m,50,0,0,clr_close,[it]);
        }
    }
}

// Set the camera - so we can automatically render some screenshots
$vpt = [0,0,22.5];
$vpr = [75,0,-45];
$vpd = 500;

*/* make image 'I3_Mega_Direct_Drive_Mk2' */ rotate([90,0,0]) {
    i3_dd_mount_mk2();
    align_extruder() extruder_placeholder();
    // translate([0,20+40+1/2,0]+[0,28,0]) top_frame_placeholder(75);
    xcar_placeholder();
    translate([0,0,19]) rotate([-90,0,0]) {
        translate([0,0,-15.5+7.5]) pushfitting();
        color("blue") let($fn=$fn*4) rotate([0,0,-90]) wire_corner(2,align_extruder_bend_r,align_extruder_bend_a);
    }
}









module i3_dd_mount_mk2() difference() {
    union() {
        align_extruder() mirror([1,0,0]) {
            translate(stepper_xyz) cylinder_bev(4+clr_close+w6,bracket_hgt,bev_m,bev_m,xyz_to_trans([1,1,0]*42/2)-outset_to_trans(4));

            intersection() {
                step_h0=36/2+clr_loose+w6;
                step_h1=stepper_xyz.x+(42/2+clr_close+w6);
                step_l_in=20;
                round_r0=7.5;
                round_r1=4+clr_close+w6;

                translate([0,stepper_xyz.y-(42/2-4),0]) round_step_center_h1_child(step_h0,step_h1,step_l_in,round_r0,round_r1) {
                    round_step_3d(step_h0,step_h1,step_l_in,round_r0,round_r1,bracket_hgt,bev_m,bev_m);
                }

                cube([50,stepper_xyz.y-(42/2-4),bracket_hgt]);
            }

            *#mirror([1,0,0]) translate([-10,0,0]) intersection() {
                step_h0=10+36/2+w6;
                step_h1=10+-stepper_xyz.x+(42/2+clr_close+w6);
                step_l_in=20;
                round_r0=2.5;
                round_r1=4+clr_close+w6;

                translate([0,stepper_xyz.y-(42/2-4),0]) round_step_center_h1_child(step_h0,step_h1,step_l_in,round_r0,round_r1) {
                    round_step_3d(step_h0,step_h1,step_l_in,round_r0,round_r1,bracket_hgt,bev_m,bev_m);
                }

                cube([50,stepper_xyz.y-(42/2-4),bracket_hgt]);
            }

            mirror([1,0,0]) intersection() {
                step_h0=-stepper_xyz.x+(42/2+clr_close+w6);
                step_h1=36/2+clr_loose+w6;
                step_l_in=0;
                round_r0=5;
                round_r1=4+clr_loose+w6;

                translate([0,10+50-4,0]) mirror([0,1,0]) round_step_center_h1_child(step_h0,step_h1,step_l_in,round_r0,round_r1) {
                    round_step_3d(step_h0,step_h1,step_l_in,round_r0,round_r1,bracket_hgt,bev_m,bev_m);
                }

                // cube([50,stepper_xyz.y-(42/2-4),bracket_hgt]);
            }

            // translate([0,0,0]) cylinder_bev(4+w6,bracket_hgt,bev_s,bev_s,xyz_to_trans([36,stepper_xyz.y-42/2+4,0]/2,gravity_top)-outset_to_trans(4));
        }

        intersection() {
            align_extruder() mirror([1,0,0]) translate([0,10,0]) cylinder_bev(4+clr_loose+w6,bracket_hgt,bev_m,bev_m,xyz_to_trans([36,50,0]/2,gravity_top)-outset_to_trans(4));

            translate([0,8,-50]) cylinder_bev(4+clr_loose+w6,100,bev_m,bev_m,xyz_to_trans([36,37+10+6,0]/2,gravity_top)-outset_to_trans(4));
        }

        intersection() {
            align_extruder() mirror([1,0,0]) translate([0,10,-50]) cylinder_bev(4+clr_loose+w6,50+bracket_hgt,bev_m,bev_m,xyz_to_trans([36,50,0]/2,gravity_top)-outset_to_trans(4));

            translate([0,8,0]) cylinder_bev(4+clr_loose+w6,50,bev_m,bev_m,xyz_to_trans([36,37+10+6,0]/2,gravity_top)-outset_to_trans(4));
        }
    }

    align_extruder() mirror([1,0,0]) {
        translate([0,0,bracket_hgt]) cylinder_bev_co_blind_downwards(3,4,1.5,bev_m,0,list_y_to_vec([0,25]));
        translate([0,0,bracket_hgt]) cylinder_bev_co_blind_downwards(8,14,4,bev_m,0,list_y_to_vec([0,15]));

        reflect_x() let(bev_r=5) translate([8+bev_r+bev_m,8+bev_r-bev_m,bracket_hgt]) rotate([0,0,180]) rotate_extrude(angle=90) polygon([
            [10,-10+bev_r],
            [10,0.01],
            [bev_r,0.01],
        ]);


        translate(stepper_xyz) {
            cylinder_bev_co_blind_upwards(4,bracket_hgt-2,bev_m,bev_s,clr_close,xyz_to_trans([1,1,0]*42/2)-outset_to_trans(4));

            translate([0,0,bracket_hgt-2]) cylinder_bev_co_through(22/2,2,bev_m,bev_m,clr_loose);

            for(it=xyz_to_trans([1,1,0]*31/2)) translate([0,0,bracket_hgt-2]) cylinder_bev_co_through(1.5,2,bev_m,bev_m,clr_close,[it]);
        }
    }

    union() {
        translate([0,-10,0]+[0,0,-50]) cylinder_bev(4+clr_loose,50,bev_s,bev_s,xyz_to_trans([36,37+10+4,0]/2,gravity_top)-outset_to_trans(4));

        for(it=xcar_m3_screw_trans) cylinder_bev_co_blind_upwards(3,3,bev_m,bev_s,clr_loose,[it]);

        for(it=xcar_screw_btm_trans) {
            // cylinder_bev_co_through(1.5,2,bev_s,bev_s,clr_close,[it,it+[0,-10,0]]);
            // cylinder_bev_co_blind_downwards(3,50-2,bev_s,0,clr_close,[it+[0,0,50],it+[0,-10,0]+[0,0,50]]);
            cylinder_bev_co_through(3.75,50,bev_m,bev_m,clr_close,[it,it+[0,-10,0]]);
        }
        // translate([0,0,50]) hull() {
        //     cylinder_bev_co_blind_downwards(3,50-2-10,bev_s,0,clr_close,xcar_screw_btm_trans);
        //     translate([0,-10,0]) cylinder_bev_co_blind_downwards(3,50-2,bev_s,0,clr_close,xcar_screw_btm_trans);
        // }
        for(it=xcar_screw_top_trans) {
            cylinder_bev_co_through(2,2,bev_s,bev_s,clr_close,[it]);
            cylinder_bev_co_blind_downwards(3.75,50-2,bev_s,0,clr_close,[it+[0,0,50]]);

            hull() for(ib=[0,bev_m]) intersection() {
                cylinder_bev_co_through(3.75+ib,50,bev_m,bev_m,clr_close,[it]);
                align_extruder() translate(-[1,1,0]*50+[0,0,bracket_hgt-(bev_m-ib)]) cube([2,2,2]*50);
            }
        }
    }
}



module align_extruder() {
    // bend_r = 140;
    // translate_to_bend_axis = stepper_xyz*ident_xyz(0,-1,0)+[0,42/2,0]-[0,0,19]+[0,0,bend_r];
    // bend_a = asin(abs(translate_to_bend_axis.y)/bend_r);

    translate(align_extruder_translate_to_bend_axis*ident_xyz(0,0,-1)) rotate([-align_extruder_bend_a,0,0]) translate(align_extruder_translate_to_bend_axis) children();
}




module wire_corner(wire_r=2/2,radius=2,angle=90,point_trans=[[0,0,0]]) {
    // wire_r=2/2;

    translate([-1,0,0]*(radius+wire_r)) {
        rotate([90,0,0]) rotate_extrude(angle=angle) translate([radius+wire_r,0]) {
            hull() for(it=point_trans) translate(it) circle(r=wire_r);
        }

        rotate([0,-angle,0]) translate([1,0,0]*(radius+wire_r)) {
            children();
        }
    }
}

function corner_len(wire_r=2/2,radius=2,angle=90,anim=0) = (radius+wire_r)*2*pi*angle/360*(1-anim);

module wire_straight(wire_r=2/2,length=10,point_trans=[[0,0,0]]) {
    // wire_r=2/2;

    linear_extrude(height=length) {
        hull() for(it=point_trans) translate(it) circle(r=wire_r);
    }
    // cylinder_bev(wire_r,length);

    translate([0,0,length]) children();
} 