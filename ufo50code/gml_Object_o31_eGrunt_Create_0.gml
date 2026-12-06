event_inherited();
runIn = true;
invincible = 1;
life = 2;
dropRate = 0;
x += 12;
xx = x;
dir = 270;
state = 7;
pDist = 128;
mSpeed = 4;
sideS = scrChoose(-1, 1);
tChance = 3;

if (x <= (camera_get_view_x(view_get_camera(0)) + 48))
    dir = 0;
else if (x > ((camera_get_view_x(view_get_camera(0)) + 384) - 48))
    dir = 180;

if (y >= (camera_get_view_y(view_get_camera(0)) + 216))
    dir = 90;
