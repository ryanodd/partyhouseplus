function scr37_SetUpAreaTransition(arg0, arg1)
{
    with (o37_Player)
    {
        stagger = 0;
        speed = 0;
    }
    
    state = 1;
    moveDir = arg0;
    
    if (moveDir == 180)
        x = areaX;
    else if (moveDir == 0)
        x = areaX + areaWidth;
    else if (moveDir == 90)
        y = areaY;
    else if (moveDir == 270)
        y = areaY + areaHeight;
    
    currArea = arg1;
    
    if (moveDir == 0 || moveDir == 180)
    {
        with (o37_Player)
            y = round(y);
    }
    
    if (moveDir == 90 || moveDir == 270)
    {
        with (o37_Player)
            x = round(x);
    }
    
    event_user(9);
    
    with (o37__Enemy)
    {
        visible = false;
        event_user(9);
    }
    
    with (o37_envTrapFire)
        miscCount = 240;
    
    if (currArea == -1)
    {
        if (moveDir == 180)
            areaX -= screenWidth;
        else if (moveDir == 0)
            areaX += screenWidth;
        else if (moveDir == 90)
            areaY -= 224;
        else if (moveDir == 270)
            areaY += 224;
        
        areaWidth = screenWidth;
        areaHeight = screenHeight;
    }
    else if (currArea == 0)
    {
        areaX = 1536;
        areaY = 1512;
        areaWidth = screenWidth * 3;
        areaHeight = screenHeight * 3;
    }
    else if (currArea == 1)
    {
        areaX = 768;
        areaY = 1296;
        areaWidth = screenWidth * 2;
        areaHeight = screenHeight * 4;
    }
    else if (currArea == 2)
    {
        areaX = 0;
        areaY = 1296;
        areaWidth = screenWidth * 2;
        areaHeight = screenHeight * 4;
    }
    else if (currArea == 4)
    {
        areaX = 0;
        areaY = 656;
        areaWidth = screenWidth * 3;
        areaHeight = screenHeight * 3;
    }
    else if (currArea == 5)
    {
        areaX = 1152;
        areaY = 656;
        areaWidth = screenWidth;
        areaHeight = screenHeight * 3;
    }
    else if (currArea == 6)
    {
        areaX = 1536;
        areaY = 864;
        areaWidth = screenWidth * 3;
        areaHeight = screenHeight * 3;
    }
    else if (currArea == 7)
    {
        areaX = 2688;
        areaY = 1504;
        areaWidth = screenWidth * 2;
        areaHeight = screenHeight * 3;
    }
    else if (currArea == 8)
    {
        areaX = 3456;
        areaY = 1504;
        areaWidth = screenWidth;
        areaHeight = 224;
    }
    else if (currArea == 9)
    {
        areaX = 3456;
        areaY = 1728;
        areaWidth = screenWidth * 2;
        areaHeight = screenHeight * 2;
    }
    else if (currArea == 10)
    {
        areaX = 2688;
        areaY = 864;
        areaWidth = screenWidth * 3;
        areaHeight = screenHeight * 3;
    }
    else if (currArea == 11)
    {
        alarm[0] = 1;
        areaX = 0;
        areaY = 0;
        areaWidth = screenWidth * 4;
        areaHeight = screenHeight * 3;
    }
    else if (currArea == 12)
    {
        alarm[0] = 1;
        areaX = 1536;
        areaY = 0;
        areaWidth = screenWidth * 3;
        areaHeight = screenHeight * 2;
    }
    else if (currArea == 13)
    {
        alarm[0] = 1;
        areaX = 1536;
        areaY = 432;
        areaWidth = screenWidth * 3;
        areaHeight = screenHeight * 2;
    }
    else if (currArea == 14)
    {
        areaX = 2688;
        areaY = 0;
        areaWidth = screenWidth * 2;
        areaHeight = screenHeight * 2;
    }
    else if (currArea == 15)
    {
        areaX = 2688;
        areaY = 432;
        areaWidth = screenWidth * 2;
        areaHeight = screenHeight * 2;
    }
    else if (currArea == 16)
    {
        areaX = 3456;
        areaY = 0;
        areaWidth = screenWidth * 2;
        areaHeight = screenHeight * 3;
    }
    else if (currArea == 17)
    {
        areaX = 3840;
        areaY = 656;
        areaWidth = screenWidth;
        areaHeight = 1072;
    }
}
