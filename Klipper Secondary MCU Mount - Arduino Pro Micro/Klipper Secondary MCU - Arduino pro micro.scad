/*
 * OpenSCAD Klipper mount for Secondary MCU (arduino pro micro + ENS160AHT2x / AHT10)
 * Licenced under CC BY-SA 4.0
 * By: TSnoad
 * https://github.com/tsnoad/TBC
 * https://hackaday.io/project/TBC
 * https://printables.com/TBC
 */

include <OpenSCAD-Helper-Library/common_params_and_modules.scad>;
include <OpenSCAD-Helper-Library/component_shared_modules.scad>;

$fn = 144;

part_base = 1;

operation_union = 1;
operation_difference = -1;

boss_hgt = 6;

sensor_option_aht10 = 1;
sensor_option_ens160aht2x = 2;

sensor_option = sensor_option_aht10;

*/* make 'Klipper_secondary_mcu_mount_aht10.stl' */ union();
*/* make 'Klipper_secondary_mcu_mount_ens160aht2x.stl' */ union();

difference() {
    features(part_base,operation_union);
    features(part_base,operation_difference);
}

module features(part,operation) {
    let(pcb_dim=arduino_pro_micro_pcb_dim,position=[pcb_dim.x/2+4/2,0,0]) {
        feature_arduino_pro_micro(part,operation,position);
        base_screws(part,operation,position,arduino_pro_micro_pcb_dim,[attach_bottom,attach_right,attach_left],[[0,0,0],[0,pcb_dim.y/2-2.25,0],[0,pcb_dim.y/2-2.25,0]]);
    }

    //boss with slots for cable tie
    translate([arduino_pro_micro_pcb_dim.x/2+25,0,0]) {
        if(operation == operation_union) cylinder_bev(1+4,boss_hgt,bev_m,bev_m,xyz_to_trans([5/2,4/2+1,0])+outset_xxyy_to_trans(20,0,0,0));
        if(operation == operation_difference) {
            reflect_y() cylinder_bev_co_through(1,boss_hgt,bev_m,bev_m,0,vec_to_array([0,4/2+1,0],2)+list_x_to_vec([-1,1]*5/2));
            cylinder_bev_co_blind_upwards(1,2,bev_m,bev_m,0,xyz_to_trans([5/2,4/2+1,0]));
        }
    }

    //AHT10 sensor
    if(sensor_option == sensor_option_aht10) let(position=-[aht10_pcb_dim.x/2+4/2,0,0]) feature_aht10(part,operation,position);

    //ENS160+AHT2X sensor
    if(sensor_option == sensor_option_ens160aht2x) let(position=-[ens160aht2x_pcb_dim.x/2+4/2,0,0]) feature_ens160aht2x(part,operation,position);

}

module base_screws(part,operation,position,pcb_dim,screw_attach_array,screw_offset_vector_or_tensor=[0,0,0]) {
    screw_offset_is_tensor = is_list(screw_offset_vector_or_tensor[0]);

    for(i=[0:len(screw_attach_array)-1]) let(screw_attach=screw_attach_array[i]) {
        screw_offset = (screw_offset_is_tensor ? screw_offset_vector_or_tensor[i] : screw_offset_vector_or_tensor);

        base_screw(part,operation,position,pcb_dim,screw_attach,screw_offset);
    }
}

module base_screw(part,operation,position,pcb_dim,screw_attach,screw_offset=[0,0,0]) {
    translate(position+(pcb_dim/2+[1,1,0]*(clr_pcb+clr_close+1.5))*screw_attach+screw_offset) {
        if(operation == operation_union) cylinder_bev(1.25+w6,boss_hgt,bev_m,bev_m);
        if(operation == operation_difference) translate([0,0,boss_hgt]) {
            if(boss_hgt > 6+1.2) {
                cylinder_bev_co_blind_downwards(1.25,6,0.5,bev_m,0);
            } else {
                translate([0,0,-boss_hgt]) cylinder_bev_co_through(1.25,boss_hgt,bev_m,bev_m,0);
            }

            cylinder_bev_co_blind_downwards(1.5,pcb_dim.z,1.5+clr_close-1.25,bev_m,clr_close,[[0,0,0],-[1,1,0]*10*screw_attach]);
            cylinder_bev(3+clr_close,4+2,bev_s,2);
        }
    }
}

arduino_pro_micro_pcb_dim = [18,36,1.6];
arduino_pro_micro_pcb_crn_r = 0;
arduino_pro_micro_pin_loc = vec_to_array(-[0,arduino_pro_micro_pcb_dim.y/2,0]+[0,1.75,0],24)+pin_array_dil(24,6*2.54,attach_top);
arduino_pro_micro_screw_trans = [];

module feature_arduino_pro_micro(part,operation,position=[0,0,0]) translate(position) {
    pcb_dim = arduino_pro_micro_pcb_dim;
    pcb_crn_r = arduino_pro_micro_pcb_crn_r;
    pin_loc = arduino_pro_micro_pin_loc;
    screw_trans = arduino_pro_micro_screw_trans;

    if(operation == operation_union) cylinder_bev(4,boss_hgt,bev_m,bev_m,xyz_to_trans(pcb_dim/2));
    if(operation == operation_difference) translate([0,0,boss_hgt]) {
        component_pcb_co(pcb_dim,pcb_crn_r);
        for(it=pin_loc) component_co_downwards(2+pcb_dim.z,boss_hgt,pin_dupont_header_co_crn_trans(it));
        for(it=screw_trans) cylinder_bev_co_through(1.25,boss_hgt,bev_m,bev_m+pcb_dim.z,0,[it+[0,0,-boss_hgt]]);

        usbc_wall_co(pcb_dim,clr_pcb,4-clr_pcb,4-w6);
    }
}


aht10_pcb_dim = [10.7,15.2,1.6];
aht10_pcb_crn_r = 0;
aht10_screw_trans = [aht10_pcb_dim/2*ident_xyz_xy+[-2.5,-4.25,0]];
aht10_pin_loc = concat(
    [for(ix=[0:4-1])for(ip=[0])[-(4-1)/2*2.54,-aht10_pcb_dim[1]/2+1.5,0]+[ix,ip,0]*2.54],
);
aht10_top_component_trans = [
    xyz_to_trans(aht10_pcb_dim/2)-outset_xxyy_to_trans(1,0.6,2.6,0.9),
];
aht10_top_component_z = [
    1.6,
];

module feature_aht10(part,operation,position=[0,0,0]) translate(position) rotate([0,0,180]) {
    pcb_dim = aht10_pcb_dim;
    pcb_crn_r = aht10_pcb_crn_r;
    pin_loc = aht10_pin_loc;
    screw_trans = aht10_screw_trans;

    if(operation == operation_union) cylinder_bev(4,boss_hgt,bev_m,bev_m,xyz_to_trans(pcb_dim/2));
    if(operation == operation_difference) translate([0,0,boss_hgt]) {
        component_pcb_co(pcb_dim,pcb_crn_r);
        for(it=pin_loc) component_co_downwards(2+pcb_dim.z,boss_hgt,pin_dupont_header_co_crn_trans(it));
        for(it=screw_trans) cylinder_bev_co_through(1.25,boss_hgt,bev_m,bev_m+pcb_dim.z,0,[it+[0,0,-boss_hgt]]);
    }
}

ens160aht2x_pcb_dim = [24,19.2,1.6];
ens160aht2x_pcb_crn_r = 0;
ens160aht2x_pin_loc = concat(
    [for(ix=[0:8-1])for(ip=[0])[-(8-1)/2*2.54,-ens160aht2x_pcb_dim[1]/2+1.5,0]+[ix,ip,0]*2.54],
);
ens160aht2x_screw_trans = [ens160aht2x_pcb_dim/2*[[-1,0,0],[0,1,0],[0,0,0]]+[2.5,-2.75,0]];
ens160aht2x_top_component_trans = [
    xyz_to_trans(ens160aht2x_pcb_dim/2)-outset_xxyy_to_trans(0.5,3.2,3.8,3),
];
ens160aht2x_top_component_z = [
    1.3,
];

module feature_ens160aht2x(part,operation,position=[0,0,0]) translate(position) rotate([0,0,180]) {
    pcb_dim = ens160aht2x_pcb_dim;
    pcb_crn_r = ens160aht2x_pcb_crn_r;
    pin_loc = ens160aht2x_pin_loc;
    screw_trans = ens160aht2x_screw_trans;

    if(operation == operation_union) cylinder_bev(4,boss_hgt,bev_m,bev_m,xyz_to_trans(pcb_dim/2));
    if(operation == operation_difference) translate([0,0,boss_hgt]) {
        component_pcb_co(pcb_dim,pcb_crn_r);
        for(it=pin_loc) component_co_downwards(2+pcb_dim.z,boss_hgt,pin_dupont_header_co_crn_trans(it));
        for(it=screw_trans) cylinder_bev_co_through(1.25,boss_hgt,bev_m,bev_m+pcb_dim.z,0,[it+[0,0,-boss_hgt]]);

        //clearance behind sensor
        cylinder_bev_co_blind_downwards(1.5,2+pcb_dim.z,bev_s,bev_m+pcb_dim.z,0,xyz_to_trans(pcb_dim/2)-outset_to_trans(1.5)-outset_xxyy_to_trans(14.6,2.4,10.1-2,1.7));
    }
}