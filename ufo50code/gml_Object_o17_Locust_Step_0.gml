event_inherited();

if (o17__Game.WAVE2_DARK)
    sprite_index = s17_LocustDark;
else
    sprite_index = s17_Locust;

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
    yVel = sin(moveCount + 1.5707963267948966) * 1;
    moveCount -= 0.1;
    xVel = sin(moveCount2 + 1.5707963267948966) * 0.75;
    moveCount2 += 0.02;
    
    if (miscCount < 1200)
    {
        miscCount += 1;
    }
    else
    {
        canShoot = false;
        state = 2;
    }
}
else if (state == 2)
{
    alarm[0] = -1;
    alarm[1] = -1;
    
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
