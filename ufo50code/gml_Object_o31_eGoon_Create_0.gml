event_inherited();
life = 2;
dropRate = 0;
xCenter = 0;
yCenter = 16;
runIn = true;
invincible = 1;
x += 12;
xx = x;
dir = 270;
state = 7;
statep = 2;
pDist = 128;
mSpeed = 4;
sideS = scrChoose(-1, 1);
tChance = 3;
fdir = 0;

if (x < (camera_get_view_x(view_get_camera(0)) + 48))
    dir = 0;
else if (x > ((camera_get_view_x(view_get_camera(0)) + 384) - 48))
    dir = 180;

if (y >= (camera_get_view_y(view_get_camera(0)) + 216))
    dir = 90;
