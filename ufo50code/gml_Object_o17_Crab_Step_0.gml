event_inherited();

if (state != 0 && tAnim != -1)
{
    if (tAnim > 0)
    {
        tAnim--;
    }
    else
    {
        image_index++;
        tAnim = -1;
    }
}

if (instance_exists(oPlayer))
    dir = point_direction(x, y, oPlayer.x, oPlayer.y);

if (state == 0)
{
    if (tAnim++ >= 10)
    {
        tAnim = 0;
        
        if (image_index == 0)
            image_index = 2;
        else
            image_index = 0;
    }
    
    if (y > stopY)
    {
        if (yVel > 0)
        {
            yVel -= 0.05;
        }
        else
        {
            tAnim = -1;
            moveCount = 0;
            state = 1;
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
    xVel = sin(moveCount2 + 1.5707963267948966) * 0.5;
    moveCount2 += 0.02;
    
    if (substate == 0)
    {
        if (ringDir > 200)
            ringDir -= 1;
        else
            substate = 1;
    }
    else if (substate == 1)
    {
        if (ringDir < 340)
            ringDir += 1;
        else
            substate = 0;
    }
}
else if (state == 2)
{
    alarm[0] = -1;
    alarm[1] = -1;
    alarm[2] = -1;
    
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
