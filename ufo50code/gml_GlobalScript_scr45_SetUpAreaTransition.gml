function scr45_SetUpAreaTransition(arg0, arg1)
{
    with (o45__EnemyTop)
        visible = false;
    
    with (o45_pNadeTop)
        instance_destroy();
    
    with (o45_pBulletTop)
        instance_destroy();
    
    with (o45_eBulletTop)
        instance_destroy();
    
    state = 31;
    moveDir = arg0;
    
    if (moveDir == 180)
        x = areaX;
    else if (moveDir == 0)
        x = areaX + areaWidth;
    else if (moveDir == 90)
        y = areaY;
    else if (moveDir == 270)
        y = areaY + areaHeight;
    
    trace("scr45_SetUpAreaTransition 1", arg0, arg1, currArea);
    currArea = arg1;
    
    if (room == rm45_CyberOwls2)
    {
        if (currArea == 0)
        {
            areaX = 1920;
            areaY = 672;
            areaWidth = screenWidth;
            areaHeight = screenHeight;
        }
        else if (currArea == 1)
        {
            areaX = 1536;
            areaY = 448;
            areaWidth = screenWidth;
            areaHeight = screenHeight * 3;
        }
        else if (currArea == 2)
        {
            areaX = 1920;
            areaY = 448;
            areaWidth = screenWidth;
            areaHeight = screenHeight;
        }
        else if (currArea == 3)
        {
            areaX = 1152;
            areaY = 672;
            areaWidth = screenWidth;
            areaHeight = screenHeight * 2;
        }
        else if (currArea == 4)
        {
            areaX = 1152;
            areaY = 448;
            areaWidth = screenWidth;
            areaHeight = screenHeight;
        }
        else if (currArea == 5)
        {
            areaX = 768;
            areaY = 896;
            areaWidth = screenWidth;
            areaHeight = screenHeight * 4;
        }
        else if (currArea == 6)
        {
            areaX = 1152;
            areaY = 1344;
            areaWidth = screenWidth * 2;
            areaHeight = screenHeight;
        }
        else if (currArea == 7)
        {
            areaX = 1536;
            areaY = 1120;
            areaWidth = screenWidth;
            areaHeight = screenHeight;
        }
        else if (currArea == 8)
        {
            areaX = 1152;
            areaY = 1120;
            areaWidth = screenWidth;
            areaHeight = screenHeight;
        }
        else if (currArea == 9)
        {
            areaX = 0;
            areaY = 1568;
            areaWidth = screenWidth * 2;
            areaHeight = screenHeight;
        }
        else if (currArea == 10)
        {
            areaX = 0;
            areaY = 1344;
            areaWidth = screenWidth;
            areaHeight = screenHeight;
        }
        else if (currArea == 11)
        {
            areaX = 384;
            areaY = 1120;
            areaWidth = screenWidth;
            areaHeight = screenHeight * 2;
        }
        else if (currArea == 12)
        {
            areaX = 0;
            areaY = 1120;
            areaWidth = screenWidth;
            areaHeight = screenHeight;
        }
        else if (currArea == 13)
        {
            areaX = 0;
            areaY = 448;
            areaWidth = screenWidth * 2;
            areaHeight = screenHeight * 3;
        }
        else if (currArea == 14)
        {
            areaX = 768;
            areaY = 672;
            areaWidth = screenWidth;
            areaHeight = screenHeight;
        }
        else if (currArea == 15)
        {
            areaX = 768;
            areaY = 224;
            areaWidth = screenWidth;
            areaHeight = screenHeight * 2;
        }
        else if (currArea == 16)
        {
            areaX = 0;
            areaY = 224;
            areaWidth = screenWidth * 2;
            areaHeight = screenHeight;
        }
        else if (currArea == 17)
        {
            areaX = 384;
            areaY = 0;
            areaWidth = screenWidth * 2;
            areaHeight = screenHeight;
        }
        else if (currArea == 18)
        {
            areaX = 0;
            areaY = 0;
            areaWidth = screenWidth;
            areaHeight = screenHeight;
        }
        else if (currArea == 19)
        {
            areaX = 1152;
            areaY = 0;
            areaWidth = screenWidth * 2;
            areaHeight = screenHeight * 2;
        }
        else if (currArea == 20)
        {
            areaX = 1920;
            areaY = 0;
            areaWidth = screenWidth;
            areaHeight = screenHeight;
        }
        else if (currArea == 21)
        {
            areaX = 1920;
            areaY = 224;
            areaWidth = screenWidth * 2;
            areaHeight = screenHeight;
        }
        else if (currArea == 22)
        {
            areaX = 2304;
            areaY = 448;
            areaWidth = screenWidth;
            areaHeight = screenHeight;
        }
        else if (currArea == 23)
        {
            areaX = 2304;
            areaY = 0;
            areaWidth = screenWidth;
            areaHeight = screenHeight;
        }
    }
    else if (currArea == -1)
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
        areaY = 2016;
        areaWidth = screenWidth;
        areaHeight = screenHeight;
    }
    else if (currArea == 1)
    {
        areaX = 1536;
        areaY = 1568;
        areaWidth = screenWidth;
        areaHeight = screenHeight * 2;
    }
    else if (currArea == 2)
    {
        areaX = 768;
        areaY = 1568;
        areaWidth = screenWidth * 2;
        areaHeight = screenHeight;
    }
    else if (currArea == 3)
    {
        areaX = 0;
        areaY = 1344;
        areaWidth = screenWidth * 2;
        areaHeight = screenHeight * 4;
    }
    else if (currArea == 4)
    {
        areaX = 768;
        areaY = 2016;
        areaWidth = screenWidth * 2;
        areaHeight = screenHeight;
    }
    else if (currArea == 5)
    {
        areaX = 768;
        areaY = 1792;
        areaWidth = screenWidth;
        areaHeight = screenHeight;
    }
    else if (currArea == 6)
    {
        areaX = 1152;
        areaY = 1792;
        areaWidth = screenWidth;
        areaHeight = screenHeight;
    }
    else if (currArea == 7)
    {
        areaX = 1920;
        areaY = 1568;
        areaWidth = screenWidth;
        areaHeight = screenHeight;
    }
    else if (currArea == 8)
    {
        areaX = 2304;
        areaY = 1344;
        areaWidth = screenWidth;
        areaHeight = screenHeight * 3;
    }
    else if (currArea == 9)
    {
        areaX = 1920;
        areaY = 2016;
        areaWidth = screenWidth * 2;
        areaHeight = screenHeight;
    }
    else if (currArea == 10)
    {
        areaX = 1920;
        areaY = 1792;
        areaWidth = screenWidth;
        areaHeight = screenHeight;
    }
    else if (currArea == 11)
    {
        areaX = 1152;
        areaY = 896;
        areaWidth = screenWidth * 3;
        areaHeight = screenHeight * 3;
    }
    else if (currArea == 12)
    {
        areaX = 768;
        areaY = 1120;
        areaWidth = screenWidth;
        areaHeight = screenHeight * 2;
    }
    else if (currArea == 13)
    {
        areaX = 2304;
        areaY = 1120;
        areaWidth = screenWidth;
        areaHeight = screenHeight;
    }
    else if (currArea == 14)
    {
        areaX = 2304;
        areaY = 896;
        areaWidth = screenWidth;
        areaHeight = screenHeight;
    }
    else if (currArea == 15)
    {
        areaX = 768;
        areaY = 672;
        areaWidth = screenWidth;
        areaHeight = screenHeight * 2;
    }
    else if (currArea == 16)
    {
        areaX = 1152;
        areaY = 448;
        areaWidth = screenWidth * 2;
        areaHeight = screenHeight * 2;
    }
    else if (currArea == 17)
    {
        areaX = 768;
        areaY = 448;
        areaWidth = screenWidth;
        areaHeight = screenHeight;
    }
    else if (currArea == 18)
    {
        areaX = 1920;
        areaY = 448;
        areaWidth = screenWidth * 2;
        areaHeight = screenHeight;
    }
    else if (currArea == 19)
    {
        areaX = 2304;
        areaY = 240;
        areaWidth = screenWidth;
        areaHeight = screenHeight;
        instance_create(2480, 416, obj_floor);
        instance_create(2496, 416, obj_floor);
    }
    
    trace("scr45_SetUpAreaTransition 1", arg0, arg1, currArea);
}
