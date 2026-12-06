event_inherited();

if (instance_exists(o26_BigBall) || x > (camera_get_view_x(view_get_camera(0)) + 384) || y > (camera_get_view_y(view_get_camera(0)) + 312))
{
    vspeed = 0;
    exit;
}

obj = instance_place(x, y, o26__FaceLeft);

if (instance_exists(obj))
{
    faceLeft = true;
    vspd = -2;
    
    with (obj)
        instance_destroy();
}

vspeed = vspd;
