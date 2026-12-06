if (invincibility > 0)
    invincibility -= 1;

if (blink > 0)
    blink -= 1;

if (damagedCount > 0)
    damagedCount -= 1;

y = camera_get_view_y(view_get_camera(0)) + offY;

if (state == -99)
{
    if (offY > -32)
        offY -= 1;
    else
        instance_destroy();
}
else if (state == -1)
{
    if (offY < 32)
        offY += 1;
    else
        state = 0;
}
else if (state == 0)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        speed = 0;
        state = 1;
        moveCount = 120;
    }
}
else if (state == 1)
{
    speed = 0;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        state = 0;
        
        if (o15_Player.x > x)
            direction = 0;
        else
            direction = 180;
        
        speed = 1;
        moveCount = 80;
    }
}

if (direction == 0 && x > ((camera_get_view_x(view_get_camera(0)) + 384) - 64))
    direction = 180;
else if (direction == 180 && x < (camera_get_view_x(view_get_camera(0)) + 32))
    direction = 0;

if (o15_Player.x < x)
    faceLeft = true;
else
    faceLeft = false;
