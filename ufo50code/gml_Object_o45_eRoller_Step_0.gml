if (instance_exists(oTextBox) || o45__Game.state == -99)
{
    speed = 0;
    exit;
}

event_inherited();

if (state == 0)
{
    if (x > (camera_get_view_x(view_get_camera(0)) + 288))
    {
        direction = 180;
        speed = 1;
    }
    else
    {
        state = mode;
    }
}
else if (state == 1)
{
    if (vspeed < 2)
        vspeed += 0.0025;
}
else if (state == 2)
{
    if (vspeed > -2)
        vspeed -= 0.0025;
}
