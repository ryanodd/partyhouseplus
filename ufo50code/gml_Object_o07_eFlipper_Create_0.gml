event_inherited();
depth = 99;
S_GRAVITY = 0.5;
S_RUN_ACCEL = 0.2;
S_RUN_FRIC = 0.5;
S_AIR_ACCEL = 0.4;
S_AIR_FRIC = 0.2;
S_JUMP_SPEED = -6;
S_DJUMP_SPEED = -4;
S_MAX_H = 1;
S_MAX_V = 5;
S_SLOPE_SLOW = 0.7;
hp = 40;
image_speed = 0.2;
state = 0;
yScaleStart = image_yscale;

if (place_meeting(x, y - image_yscale, obj_floor) && !place_meeting(x, y + image_yscale, obj_floor))
    image_yscale *= -1;

flip = undefined;
flipPrev = flip;
flipStart = flip;
moveCount = 30 + scrIRandom(30);
faceLeft = image_xscale == -1;
hspd = 0;
img = 0;
alarm[0] = 2;
alarm[1] = 1;
