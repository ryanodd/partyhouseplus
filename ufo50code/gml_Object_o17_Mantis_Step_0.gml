event_inherited();

if (delayCount > 0)
{
    delayCount -= 1;
    
    if (delayCount == 0)
    {
        speed = currSpeed;
    }
    else
    {
        speed = 0;
        exit;
    }
}

if (moveCount > 0)
    moveCount -= 1;

if (instance_exists(oPlayer))
    dir = point_direction(x, y, oPlayer.x, oPlayer.y);

if (state == 0)
{
    if (y > stopY)
    {
        direction = rand(1, 360);
        speed = 2;
        state = 1;
        moveCount = 1000;
    }
}
else if (state == 1)
{
    if (x < (camera_get_view_x(view_get_camera(0)) + 16) || x > ((camera_get_view_x(view_get_camera(0)) + 384) - 16) || y < (camera_get_view_y(view_get_camera(0)) + 16) || y > (camera_get_view_y(view_get_camera(0)) + 92))
        move_towards_point(camera_get_view_x(view_get_camera(0)) + 192, (camera_get_view_y(view_get_camera(0)) + 108) - 64, speed);
    
    if (speed > 0)
    {
        speed -= 0.01;
    }
    else
    {
        miscCount = 10;
        state = 2;
    }
}
else if (state == 2)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        direction = rand(1, 360);
        speed = 2;
        state = 1;
    }
}
else if (state == 3)
{
    if (x < (camera_get_view_x(view_get_camera(0)) - 16) || x > (camera_get_view_x(view_get_camera(0)) + 384 + 16) || y < (camera_get_view_y(view_get_camera(0)) - 64) || y > (camera_get_view_y(view_get_camera(0)) + 216 + 16))
    {
        nullDeath = true;
        instance_destroy();
    }
}
