x += 16;
y += 16;
life = 3;
dFlash = 0;
hitId = -1;

if (x > (camera_get_view_x(view_get_camera(0)) + 192))
    face = -1;
else
    face = 1;

t = 0;
image_speed = 0;
