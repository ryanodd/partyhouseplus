event_inherited();
scr35_EnemyInit();
scr35_EnemyDetails("DOLL", 20, 55);
depth = 10;
string_offsets = ds_map_create();
ds_map_set(string_offsets, s35_ePuppet, 
{
    arm_lef_x: [32, 36, 42, 36],
    arm_lef_y: [42, 44, 48, 55],
    arm_rig_x: [94, 94, 97, 91],
    arm_rig_y: [52, 50, 42, 45],
    leg_lef_x: [39, 63, 75, 68],
    leg_lef_y: [100, 107, 104, 100],
    leg_rig_x: [90, 91, 43, 66],
    leg_rig_y: [100, 82, 104, 108]
});
ds_map_set(string_offsets, s35_ePuppetStab, 
{
    arm_lef_x: [33, 44, 57],
    arm_lef_y: [41, 32, 66],
    arm_rig_x: [96, 79, 95],
    arm_rig_y: [66, 86, 25],
    leg_lef_x: [42, 56, 73],
    leg_lef_y: [103, 89, 88],
    leg_rig_x: [74, 70, 67],
    leg_rig_y: [98, 91, 96]
});
ds_map_set(string_offsets, s35_ePuppetHurt, 
{
    arm_lef_x: [52, 36, 41, 52, 52],
    arm_lef_y: [74, 79, 40, 87, 87],
    arm_rig_x: [80, 88, 92, 70, 70],
    arm_rig_y: [74, 40, 79, 87, 87],
    leg_lef_x: [55, 86, 43, 40, 40],
    leg_lef_y: [105, 92, 96, 101, 101],
    leg_rig_x: [74, 69, 60, 87, 87],
    leg_rig_y: [105, 96, 92, 101, 101]
});
