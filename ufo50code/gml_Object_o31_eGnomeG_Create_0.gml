event_inherited();
dangerous = true;
invincible = 0;
image_index = 2;

if (x < (camera_get_view_x(view_get_camera(0)) + 32))
{
    dir = 180;
    face = -1;
}
else
{
    dir = 0;
    face = 1;
}

state = 20;
