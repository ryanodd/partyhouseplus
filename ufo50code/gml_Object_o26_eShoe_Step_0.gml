event_inherited();

if (instance_exists(o26_BigBall) || x > (camera_get_view_x(view_get_camera(0)) + 384) || y > (camera_get_view_y(view_get_camera(0)) + 312))
    exit;

obj = instance_place(x, y, o26__FaceLeft);

if (instance_exists(obj))
{
    faceLeft = true;
    
    with (obj)
        instance_destroy();
}

if (core != -1)
{
    x = core.x + 8 + (cos(angle) * 48);
    y = core.y + 8 + (sin(angle) * 48);
    
    if (faceLeft)
        angle -= 0.017453292519943295;
    else
        angle += 0.017453292519943295;
}
