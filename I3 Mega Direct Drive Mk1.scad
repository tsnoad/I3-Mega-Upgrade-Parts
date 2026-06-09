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

stepper_xyz = [6.2,max(
    // (42+2*16)/2+10,
    // 42/2+clr_close+26+(7.5/2+clr_close+w2),
    37+2+clr_loose+42/2
),0];


stepper_screw_trans = vec_to_array(stepper_xyz,4)+xyz_to_trans([1,1,0]*31/2);

bracket_hgt = 19-13/2;

side_w = w6+2;

align_extruder_bend_r = 130-15;
align_extruder_translate_to_bend_axis = stepper_xyz*ident_xyz(0,-1,0)+[0,42/2,0]-[0,0,19]+[0,0,align_extruder_bend_r];
align_extruder_bend_a = asin(abs(align_extruder_translate_to_bend_axis.y)/align_extruder_bend_r);

*/* make 'I3_Mega_Direct_Drive_Mk1' */ rotate([0,180,0]) direct_drive_mount_v1();

// Set the camera - so we can automatically render some screenshots
$vpt = [0,0,15];
$vpr = [75,0,-45];
$vpd = 500;
*/* make image 'I3_Mega_Direct_Drive_Mk1' */ rotate([90,0,0]) {
    direct_drive_mount_v1();
    extruder_placeholder();
    xcar_placeholder();
    // translate([0,98+40+1/2,0]) top_frame_placeholder(75);
    translate([0,0,19]) rotate([-90,0,0]) translate([0,0,-15.5+7.5]) {
        pushfitting();
        color("blue") cylinder_bev(2,40);
    }
}

direct_drive_mount_v1();

//Assembly view
extruder_placeholder();
xcar_placeholder();
translate([0,98+40+1/2,0]) top_frame_placeholder(75);
translate([0,0,19]) rotate([-90,0,0]) translate([0,0,-15.5+7.5]) pushfitting();





module direct_drive_mount_v1() mirror([1,0,0]) difference() {
    union() {
        difference() {
            union() {
                body1(true);
                if(side_w>0) body15(true);
                body2(true);
                body3(true);
                body4(true);
            }
            rotate([0,0,0]) translate([0,6,0]*0) trigrid_co_through(0.5,6,extent=100,bracket_hgt,bev_s,bev_s);
        }
        body1(true);
        *if(side_w>0) difference() {
            body15(true);
            body15(false,true);
        }
        difference() {
            union() {
                // body1(true);
                if(side_w>0) body15(true);
                body2(true);
                body3(true);
                body4(true);
            }
            if(side_w>0) body15(false,true);
            body2(false,true);
            body3(false,true);
            body4(false,true);
        }
        body5(true);
    }
    body1(false,true);
    body5(false,true);
}

module body1(pos=true,neg=false) translate(stepper_xyz) {
    if(pos) cylinder_bev(4+clr_close+w6,bracket_hgt,bev_m,bev_m,xyz_to_trans([1,1,0]*42/2)-outset_to_trans(4));

    if(neg) cylinder_bev_co_blind_upwards(4,bracket_hgt-2,bev_m,bev_s,clr_close,xyz_to_trans([1,1,0]*42/2)-outset_to_trans(4));

    if(neg && bracket_hgt>2) {
        cylinder_bev_co_blind_upwards(4,bracket_hgt-2,bev_m,bev_s,clr_close,xyz_to_trans([1,1,0]*42/2)-outset_to_trans(4));

        translate([0,0,bracket_hgt-2]) cylinder_bev_co_through(22/2,2,bev_m,bev_m,clr_close);

        for(it=xyz_to_trans([1,1,0]*31/2)) translate([0,0,bracket_hgt-2]) cylinder_bev_co_through(1.5,2,bev_m,bev_m,clr_close,[it]);
    }

    if(neg && bracket_hgt<=2) {
        cylinder_bev_co_through(4,bracket_hgt,bev_m,bev_s,clr_close,xyz_to_trans([1,1,0]*42/2)-outset_to_trans(4));
    }
}

module body15(pos=true,neg=false) translate(stepper_xyz) {
    crn_trans_base = xyz_to_trans([1,1,0]*42/2)-outset_to_trans(4);
    crn_trans = concat(crn_trans_base,crn_trans_base+outset_xxyy_to_trans(1,1,0,-1)*side_w);

    if(pos) cylinder_bev(4+clr_close+w6,bracket_hgt,bev_m,bev_m,crn_trans);

    if(neg) cylinder_bev_co_through(4,bracket_hgt,bev_m,bev_m,clr_close,crn_trans);
}

module body2(pos=true,neg=false) intersection() {
    step_h0=xcar_screw_xyz.x+(7.5/2+clr_close+w6);
    step_h1=stepper_xyz.x+(42/2+clr_close+w6)+side_w;
    step_l_in=0;
    round_r0=7.5;
    round_r1=4+clr_close+w6+side_w;

    // translate([0,stepper_xyz.y-(42/2+clr_close+w6)-round_r0,0]) {
    translate([0,stepper_xyz.y-(42/2-4),0]) round_step_center_h1_child(step_h0,step_h1,step_l_in,round_r0,round_r1) {
        if(pos) round_step_3d(step_h0,step_h1,step_l_in,round_r0,round_r1,bracket_hgt,bev_m,bev_m);

        if(neg) round_step_3d_co_through(step_h0-w6,step_h1-w6,step_l_in,round_r0+w6,round_r1-w6,bracket_hgt,bev_m,bev_m);
    }

    cube([50,stepper_xyz.y-(42/2-4),bracket_hgt]);
}

module body3(pos=true,neg=false) mirror([1,0,0]) intersection() {
    step_h0=xcar_screw_xyz.x+(7.5/2+clr_close+w6);
    step_h1=-stepper_xyz.x+(42/2+clr_close+w6)+side_w;
    step_l_in=0;
    round_r0=7.5;
    round_r1=4+clr_close+w6+side_w;

    // translate([0,stepper_xyz.y-(42/2+clr_close+w6)-round_r0,0]) {
    translate([0,stepper_xyz.y-(42/2-4),0]) round_step_center_h1_child(step_h0,step_h1,step_l_in,round_r0,round_r1) {
        if(pos) round_step_3d(step_h0,step_h1,step_l_in,round_r0,round_r1,bracket_hgt,bev_m,bev_m);

        if(neg) round_step_3d_co_through(step_h0-w6,step_h1-w6,step_l_in,round_r0+w6,round_r1-w6,bracket_hgt,bev_m,bev_m);
    }

    cube([50,stepper_xyz.y-(42/2-4),bracket_hgt]);
}

module body4(pos=true,neg=false) intersection() {
    crn_trans = xy1xy2_to_trans(list_x_to_vec([-1,1]*xcar_screw_xyz.x)+list_y_to_vec([0,50]))-outset_xxyy_to_trans(0,0,(7.5/2+clr_close+w6)+5,0);

    if(pos) {
        difference() {
            cylinder_bev(7.5/2+clr_close+w6,bracket_hgt,bev_m,bev_m,crn_trans);

            for(it=xcar_screw_btm_trans) cylinder_bev_co_through(7.5/2,bracket_hgt,bev_m,bev_m,clr_close,[it]);
        }
    }

    if(neg) intersection() {
        cylinder_bev_co_through(7.5/2,bracket_hgt,bev_m,bev_m,clr_close,crn_trans);

        intersection_for(it=xcar_screw_btm_trans) translate(it) rotate_extrude() let(rad=7.5/2+clr_close+w6) polygon([
            [50,-0.01],
            [rad-bev_m,-0.01],
            [rad,bev_m],
            [rad,bracket_hgt-bev_m],
            [rad-bev_m,bracket_hgt+0.01],
            [50,bracket_hgt+0.01],
        ]);
    }

    translate(-[50,0,0]) cube([2*50,stepper_xyz.y-(42/2+clr_close+w6/2),bracket_hgt]);
}

module body5(pos=true,neg=false) {
    if(pos) intersection() {
        for(it=xcar_screw_top_trans) cylinder_bev(7.5/2+clr_close+w6,bracket_hgt,bev_m,bev_m,[it,it+[sign(it.x),0,0]*10]);
        body4(true);
    }

    if(pos) for(it=xcar_m3_screw_trans) cylinder_bev(5.3/2+clr_close+w6,bracket_hgt,bev_m,bev_m,[it,it+[0,5,0]]);

    if(neg && bracket_hgt>2) {
        translate([0,0,bracket_hgt]) for(it=xcar_screw_top_trans) translate(it) mirror([0,0,1]) counterbore_bev_co_through(7.5/2,2,bracket_hgt-2,bracket_hgt,bev_m,bev_m,clr_close);

        for(it=xcar_m3_screw_trans) cylinder_bev_co_blind_upwards(5.3/2,5,bev_s,bev_m,clr_close,[it,it+[0,5,0]]);
    }

    if(neg && bracket_hgt<=2) {
        for(it=xcar_screw_top_trans) translate(it) cylinder_bev_co_through(7.5/2,bracket_hgt,bev_m,bev_m,clr_close);

        for(it=xcar_m3_screw_trans) cylinder_bev_co_through(5.3/2,bracket_hgt,bev_s,bev_m,clr_close,[it,it+[0,5,0]]);
    }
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