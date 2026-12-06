init = false;
t = 0;
phase = 1;
wCount = 6;
wid = 48;
wagonType = o03_eFerrisWagon2;
dCount = 0;
dir = 0;
spacing = 360 / wCount;
rspeed = 0;
xx = x + 16;
yy = y + 16;

if (x < (camera_get_view_x(view_get_camera(0)) + 192))
    state = 0;
else
    state = 1;

yspeed = 0;
firstLand = true;
image_speed = 0;
image_index = 0;
