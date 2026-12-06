event_inherited();

if (instance_exists(o26_BigBall) || x > (camera_get_view_x(view_get_camera(0)) + 384) || y > (camera_get_view_y(view_get_camera(0)) + 216))
    exit;

if (idleCount > 0)
    idleCount -= 1;

if (state == 0)
{
    faceLeft = false;
    direction = 0;
    speed = 1;
    
    if (!instance_place(x, y - 32, o26__Wall) && idleCount == 0)
    {
        idleCount = 4;
        state = 1;
        speed = 0;
    }
}
else if (state == 1)
{
    faceLeft = false;
    direction = 90;
    speed = 1;
    
    if (!instance_place(x - 32, y, o26__Wall) && idleCount == 0)
    {
        idleCount = 4;
        state = 2;
        speed = 0;
    }
}
else if (state == 2)
{
    faceLeft = true;
    direction = 180;
    speed = 1;
    
    if (!instance_place(x, y + 32, o26__Wall) && idleCount == 0)
    {
        idleCount = 4;
        state = 3;
        speed = 0;
    }
}
else if (state == 3)
{
    faceLeft = true;
    direction = 270;
    speed = 1;
    
    if (!instance_place(x + 32, y, o26__Wall) && idleCount == 0)
    {
        idleCount = 4;
        state = 0;
        speed = 0;
    }
}
