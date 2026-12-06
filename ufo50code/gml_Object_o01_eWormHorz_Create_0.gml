event_inherited();
depth = 180;
S_GRAVITY = 0.3;
S_RUN_ACCEL = 0.2;
S_RUN_FRIC = 0.5;
S_AIR_ACCEL = 0.4;
S_AIR_FRIC = 0.2;
S_JUMP_SPEED = -6;
S_DJUMP_SPEED = -4;
S_MAX_H = 1;
S_MAX_V = 4;
S_SLOPE_SLOW = 0.7;
hp = 1;
image_speed = 0.2;
state = 0;
moveCount = 30;
faceLeft = false;
crouching = false;
grabbed = false;
offsetX = 8;
offsetY = 12;
hspd = 1;

if (place_meeting(x + 16, y, obj_floor))
{
    faceLeft = true;
    hspd *= -1;
}

thrownCount = 0;
