event_inherited();

if (instance_exists(o26_BigBall) || x > (camera_get_view_x(view_get_camera(0)) + 384) || y > (camera_get_view_y(view_get_camera(0)) + 312))
    exit;

if (instance_place(x, y + vspeed, o26_SoccerBall) && collideWithBall)
{
    if (state == 0)
        state = 1;
    else
        state = 0;
}

if (state == 0)
{
    direction = 270;
    
    if (y < (camera_get_view_y(view_get_camera(0)) + 108))
    {
        if (speed > 0)
            speed -= 0.02;
        else
            state = 1;
    }
    else
    {
        speed = 2;
    }
}
else if (state == 1)
{
    direction = 90;
    
    if (y > (camera_get_view_y(view_get_camera(0)) + 108))
    {
        if (speed > 0)
            speed -= 0.02;
        else
            state = 0;
    }
    else
    {
        speed = 2;
    }
}
