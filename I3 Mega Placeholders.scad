/*
 * OpenSCAD I3 Mega Direct Drive Mount
 * Licenced under CC BY-SA 4.0
 * By: TSnoad
 * https://github.com/tsnoad/TBC
 * https://hackaday.io/project/TBC
 * https://printables.com/TBC
 */


//top frame placeholder
module top_frame_placeholder(wid=200) color("#333333") translate([-wid/2,0,45]) rotate([0,90,0]) {
    cylinder_bev(1/2,wid,0,0,[[0,0,0],[0,-40,0]]);
    cylinder_bev(1/2,wid,0,0,[[0,0,0],[51,0,0]]);
}

module xcar_placeholder() translate([0,0,-2]) union() {
    color("#333333") {
        cylinder_bev(2,2,bev_s,bev_s,xyz_to_trans([64.5,52,0]/2,gravity_bottom)-outset_to_trans(2));

        translate([0,-10,0]) cylinder_bev(4,2,bev_s,bev_s,xyz_to_trans([36,37+10,0]/2,gravity_top)-outset_to_trans(4));
        reflect_x() translate([36/2+4,-10,0]) rotate([0,0,90]) round_step_3d(10,10+37,0,4,4,2,bev_s,bev_s);

        for(it=concat(xcar_screw_btm_trans,xcar_screw_top_trans,xcar_m3_screw_trans)) translate(it+[0,0,2]+(it.y==xcar_screw_top_trans[0].y?1:0)*[0,0,2]) difference() {
            union() {
                cylinder_bev(3,2,bev_m,1);
                translate([0,0,bev_m]) cylinder_bev_rad(3,-bev_m+2,0,1);
            }
            translate([0,0,2]) cylinder_bev_co_blind_downwards(0.01,1.5,0,bev_s,0,points_reg_polygon_flat(6)*1);
        }

        translate([0,0,2]) difference() {
            union() {
                difference() {
                    union() {
                        cylinder_bev(2,2,bev_s,bev_s,xyz_to_trans([64.5,52,0]/2,gravity_bottom)-outset_to_trans(2));

                        translate([0,-2,0]) rotate([-90,0,0]) cylinder_bev(2,2,bev_s,bev_s,xyz_to_trans([64.5,70.5,0]/2,gravity_bottom)-outset_to_trans(2));
                    }
                    translate(-[64.5,0,0]/2+[0,-1,1]*(2+2)) rotate([0,90,0]) {
                        translate([0,0,-0.01]) cube([1,1,0]*(50)+[0,0,64.5+2*0.01]);                
                    }
                }

                translate(-[64.5,0,0]/2+[0,-1,1]*(2+2)) rotate([0,90,0]) intersection() {
                    difference() {
                        cylinder_bev(2+2,64.5,bev_s,bev_s);
                        cylinder_bev_co_through(2,64.5,bev_s,bev_s);
                    }
                    cube([1,1,0]*(2+2)+[0,0,64.5]);
                }

                intersection() {
                    translate([0,-2-(52-2),0]) rotate([-90,0,0]) cylinder_bev(2,52-2,bev_s,bev_s,xyz_to_trans([64.5,70.5,0]/2,gravity_bottom)-outset_to_trans(2));

                    translate(-[64.5,0,0]/2+[0,-1,1]*(2)) rotate([0,90,0]) cylinder_bev(2,64.5,bev_s,bev_s,xyz_to_trans([70.5+10,52-2,0]/2,gravity_bottomleft)-outset_to_trans(2));
                }
            }
            translate([0,0,19]) rotate([-90,0,0]) {
                translate([0,0,-2]) cylinder_bev_co_through(8,2,bev_m,bev_m);
                translate([0,0,-2-10]) cylinder_bev(8+2,10,bev_m,bev_m);
            }
        }
    }

    color("#B5A642") {
        translate([0,0,19]) rotate([-90,0,0]) {
            translate([0,0,-52+10]) mirror([0,0,1]) {
                cylinder_bev(bev_s,10+4,bev_s,bev_s,points_reg_polygon_flat(6)*4);
                translate([0,0,10+4]) cylinder_bev_stud(1,2,2,0);
            }
        }
    }

    color("#999999") {
        translate([0,0,-10]) cylinder_bev(2,10,bev_s,bev_s,xyz_to_trans([25,37+2,0]/2,gravity_top)-outset_to_trans(2));
        translate([0,0,-48]) cylinder_bev(2,48,bev_s,bev_s,xyz_to_trans([25,37+2-7,0]/2,gravity_top)-outset_to_trans(2));
    }
}



//extruder placeholder
module extruder_placeholder() translate(stepper_xyz*ident_xyz(-1,1,0)+[0,0,-13/2+19]) union() {
    *difference() {
        cylinder_bev(2,13,bev_m,bev_m,xyz_to_trans([1,1,0]*42/2)-outset_to_trans(2));
        // for(it=xyz_to_trans([1,1,0]*31/2)) cylinder_bev_co_through(1.5,13,bev_m,bev_m,clr_close,[it]);
    }

    mirror([1,0,0]) reflect_y() translate([-stepper_xyz.x,42/2,13/2]) rotate([-90,0,0]) {
        pushfitting();
    }

    color("#333333") difference() {
        union() {
            mirror([0,1,0]) translate([0,42/2-14.5,0]) union() {
                cylinder_bev(2,13,bev_m,bev_m,xyz_to_trans([42,14.5,0]/2,gravity_top)-outset_to_trans(2));
                cylinder_bev(7/2,13,bev_m,bev_m,vec_to_array([0,7/2,0],2)+list_x_to_vec(-[0,57-42/2]+[-1,1]*7/2));
            }

            translate([0,42/2-10,0]) union() {
                cylinder_bev(2,13,bev_m,bev_m,xyz_to_trans([42,10,0]/2,gravity_top)-outset_to_trans(2));
                cylinder_bev(7/2,13,bev_m,bev_m,vec_to_array([0,7/2,0],2)+list_x_to_vec(-[0,57-42/2]+[-1,1]*7/2));
            }
        }
        for(it=xyz_to_trans([1,1,0]*31/2)) cylinder_bev_co_through(1.5,13,bev_m,bev_m,clr_close,[it]);
    }

    translate([0,0,-2-40]) difference() {
        union() {
            translate([0,0,bev_m]) color("#333333") cylinder_bev(5-bev_m,40-2*bev_m,0,0,xyz_to_trans([1,1,0]*42/2)-outset_to_trans(5));
            color("#CFD4D9") cylinder_bev(5,10,bev_m,bev_m,xyz_to_trans([1,1,0]*42/2)-outset_to_trans(5));
            translate([0,0,40-10]) color("#CFD4D9") cylinder_bev(5,10,bev_m,bev_m,xyz_to_trans([1,1,0]*42/2)-outset_to_trans(5));

            color("#CFD4D9") translate([0,0,40]) cylinder_bev_stud(22/2,2,bev_s,bev_m);
        }
        color("#CFD4D9") for(it=xyz_to_trans([1,1,0]*31/2)) cylinder_bev_co_blind_downwards(1.5,10,bev_m,bev_m,0,[it+[0,0,40]]);
    }
    
    color("#CFD4D9") intersection() {
        cylinder_bev(5/2,20,0,bev_m);
        translate([0,-5/2+4.5/2,0]) cylinder_bev(4.5/2,20,0,bev_m,list_x_to_vec([-1,1]*10));
    }
    // cylinder(r=6.2-1.75/2,h=12);
    color("#B5A642") duplicate_radial_by_n(36/4) translate([0,0,1]-[1,1,0]/2*(6.2-1.75/2)/cos(45)) cube([1,1,0]*(6.2-1.75/2)/cos(45)+[0,0,12]);
}

module pushfitting() {
    color("#B5A642") difference() {
        union() {
            cylinder_bev(9.6/2,12-2,bev_m,0);
            translate([0,0,bev_m]) cylinder_bev_rad(9.6/2,-bev_m+12,0,2);
            translate([0,0,2]) intersection() {
                cylinder_bev(0.01,6.5,0,0,points_reg_polygon_flat(6)*10/2);
                cylinder_bev(10/2/cos(30),6.5,10/2/cos(30)-9.6/2,10/2/cos(30)-9.6/2);
            }
        }
        cylinder_bev_co_through(1,4,bev_s,bev_s);
        translate([0,0,12]) cylinder_bev_co_blind_downwards(2,12-4,bev_s,bev_s);
    }
    color("blue") difference() {
        translate([0,0,15.5]) mirror([0,0,1]) {
            cylinder_bev(10.7/2,1.5,bev_s,bev_s);
            translate([0,0,1.5]) cylinder_bev_stud(3,2,bev_s,bev_s);
        }
        translate([0,0,12]) cylinder_bev_co_through(2,3.5,bev_s,bev_m);
    }
}