event_inherited();

if (instance_exists(o26_BigBall) || x > (camera_get_view_x(view_get_camera(0)) + 384) || y > (camera_get_view_y(view_get_camera(0)) + 312))
    exit;

if (vspeed < 4)
    vspeed += 0.1;

if (instance_place(x, y + vspeed, o26__Wall))
{
    if (vspeed < 0)
        vspeed = 0;
    else
        vspeed = -8;
}
