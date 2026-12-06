event_inherited();

if (tSpawn > 0)
    tSpawn--;

if (instance_exists(oPlayer))
    dir = point_direction(x, y, oPlayer.x, oPlayer.y);

if (state == 0)
{
    if (y > stopY)
    {
        if (yVel > 0)
        {
            yVel -= 0.05;
        }
        else
        {
            state = 1;
            moveCount = 0;
        }
    }
    else
    {
        yVel = 2;
    }
}
else if (state == 1)
{
    if (moveCount < 200)
    {
        moveCount += 1;
    }
    else
    {
        canShoot = false;
        state = 2;
    }
}
else if (state == 2)
{
    if (x > 108)
    {
        if (xVel < 4)
            xVel += 0.025;
    }
    else if (xVel > -4)
    {
        xVel -= 0.025;
    }
    
    if (yVel < 2)
        yVel += 0.25;
}
