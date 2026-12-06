state = 0;
t = 0;
x += 8;
y += 8;
life = 2;
dFlash = 0;
hitId = -1;
image_speed = 0;

if (x > (camera_get_view_x(view_get_camera(0)) + 192))
    face = -1;
else
    face = 1;

depth = 10;
