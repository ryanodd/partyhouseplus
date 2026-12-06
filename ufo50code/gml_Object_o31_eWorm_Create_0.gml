event_inherited();
life = 3;
stunnable = false;
dropRate = 0;
runIn = true;
invincible = 2;
dangerous = false;
burrow = true;
tDust = 0;
rise = 0;
tInv = 0;

if (x < (camera_get_view_x(view_get_camera(0)) + 48))
    dir = 0;
else if (y > (camera_get_view_y(view_get_camera(0)) + 216))
    dir = 90;
else if (x > ((camera_get_view_x(view_get_camera(0)) + 384) - 48))
    dir = 180;
else
    dir = 270;

sdir = 0;
sine = scrChoose(90, 270);
img = 0;
img2 = 0;
spd = 2;
spdNorm = 0.9;
tailSpread = 8;
siz = 6;
tTrack = 15;
miniworm = false;
wiggle = 5;
xRise = x;
yRise = y;
init = false;

for (var i = 0; i < 10; i++)
    tail[i] = -4;
