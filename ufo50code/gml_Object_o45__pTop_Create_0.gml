event_inherited();
scrInputClear();
depth = 100;
image_speed = 0.2;
skipFrame = true;
skipCount = 0;
state = 0;
type = 0;
hp = 2;
bulletSpeed = 4;
gui_intro = -1;
gui_dialog = 0;

if (room == rm45_CyberOwls2)
{
    gui_intro = 0;
    gui_dialog = 3;
}

respawn_view_x = x;
respawn_view_y = y;
cashOutRoom = false;
faceLeft = false;
swapTimer = 0;
xVel = 0;
yVel = 0;
hsf = 0;
vsf = 0;
currSpeed = 0;
walkSpeed = 1;
canCheck = true;
sprite_index = s45_pTopR;
moveCount = 0;
invincibility = 0;
blink = 0;
blinkToggle = false;
stunCount = 0;
stunned = false;
respawn_x = x;
respawn_y = y;
recoveries = 1;
