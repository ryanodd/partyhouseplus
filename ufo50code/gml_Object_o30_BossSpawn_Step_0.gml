event_inherited();

if (state == CHASE)
{
    timer++;
    
    if (x <= LEFT_BOUNDARY || x >= RIGHT_BOUNDARY || y <= TOP_BOUNDARY || y >= BOTTOM_BOUNDARY)
        timer = 0;
    
    if ((timer == 0 || timer == 230) && verify(o30_Player))
    {
        var tX = o30_Player.x + 16;
        var tY = o30_Player.y + 28;
        
        if (lured && verify(o30_Landmine))
        {
            tX = o30_Landmine.x;
            tY = o30_Landmine.y - 8;
        }
        
        moveDirection = scrJTopDown_AimAt(id, tX, tY, 0);
        
        if (moveDirection > 8)
            moveDirection -= 8;
        
        if (moveDirection < 1)
            moveDirection += 8;
    }
    
    if (timer == 70 && verify(o30_Player))
    {
        var tX = o30_Player.x + 16;
        var tY = o30_Player.y + 28;
        
        if (lured && verify(o30_Landmine) && verify(o30_Game))
        {
            if (o30_Game.gear[o30_Game.LURE] > 0)
            {
                tX = o30_Landmine.x;
                tY = o30_Landmine.y - 8;
            }
        }
        
        moveDirection = scrJTopDown_AimAt(id, tX, tY, 0);
        moveDirection += scrChoose(-2, 2);
        
        if (moveDirection > 8)
            moveDirection -= 8;
        
        if (moveDirection < 1)
            moveDirection += 8;
    }
    
    if (timer < 140)
    {
        if (moveDirection)
            scrJTopDown_Accelerate(id, moveDirection, 0.2, 0, 0.5);
        
        image_speed = 0.35;
    }
    
    if (timer >= 140 && timer < 200)
    {
        image_speed = 0.35;
        moveDirection = 0;
        scrJTopDown_Accelerate(id, moveDirection, 1, 1, false);
    }
    
    if (timer >= 200 && timer < 230)
    {
        image_speed = 3;
        moveDirection = 0;
        scrJTopDown_Accelerate(id, moveDirection, 1, 1, false);
    }
    
    if (timer >= 230 && timer < 290)
    {
        if (moveDirection)
            scrJTopDown_Accelerate(id, moveDirection, 0.2, 0, 3);
        
        image_speed = 3;
    }
    
    if (timer >= 290)
        timer = 0;
}

if (state == STOPPED)
{
    deltaX = 0;
    deltaY = 0;
    image_speed = 0.35;
    
    if (spawnTimer)
    {
        spawnTimer--;
        
        if (spawnTimer == 0)
            state = CHASE;
    }
}
