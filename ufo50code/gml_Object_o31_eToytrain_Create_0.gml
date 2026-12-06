event_inherited();
dropRate = 0;
stunnable = false;
deathAnim = 2;
carNext = -4;
init = false;
passive = false;
num = 5;
tt = 0;

if (x < (camera_get_view_x(view_get_camera(0)) + 192))
{
    face = 1;
    x = camera_get_view_x(view_get_camera(0)) + 40;
}
else
{
    face = -1;
    x = camera_get_view_x(view_get_camera(0)) + 344;
}

spd = 0.75;
dirs[0] = 1;
dirs[1] = 0;
dirs[2] = 0;
dirs[3] = -1;
dirs[4] = -1;
dirs[5] = 0;
dirs[6] = 1;
dirs[7] = 0;
image_index = 1;
