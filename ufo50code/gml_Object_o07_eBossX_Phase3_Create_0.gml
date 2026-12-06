event_inherited();
depth = 99;
S_GRAVITY = 0.3;
S_RUN_ACCEL = 0.2;
S_RUN_FRIC = 0.5;
S_AIR_ACCEL = 0.4;
S_AIR_FRIC = 0.2;
S_JUMP_SPEED = -6;
S_DJUMP_SPEED = -4;
S_MAX_H = 1;
S_MAX_V = 8;
S_SLOPE_SLOW = 0.7;
maxHP = 999;
hp = maxHP;
damage = 10;
image_speed = 0.2;
state = -1;
flip = false;
moveCount = 30;
faceLeft = false;
hspd = 0;
img = 0;
noLeech = true;
weakSpot = 3;
reflectShot = false;
moveList = ds_list_create();
ds_list_add(moveList, 0);
ds_list_add(moveList, 1);
ds_list_add(moveList, 2);
ds_list_add(moveList, 3);
moveCurr = 0;
myHead = instance_create(x, y, o07_eBossX_Phase3_Head);

with (myHead)
{
    myBody = other.id;
    visible = false;
    alarm[9] = 1;
}
