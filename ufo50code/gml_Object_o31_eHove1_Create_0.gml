event_inherited();
life = 2;
hitFull = true;
deathAnim = 2;
stunnable = false;
runIn = true;
x -= 4;
sine = scrChoose(90, 270);
ysp = 0;
yOff = 0;
high = false;
shadow = true;

if (x < (camera_get_view_x(view_get_camera(0)) + 48))
    dir = 0;
else if (x > ((camera_get_view_x(view_get_camera(0)) + 384) - 48))
    dir = 180;
else
    dir = 270;

spd = 1;
image_speed = 1/3;
