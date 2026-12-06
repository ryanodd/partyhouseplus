event_inherited();

if (state == CHASE)
{
    timer++;
    
    if (spawnTimer)
        spawnTimer--;
    
    if (x <= LEFT_BOUNDARY || x >= RIGHT_BOUNDARY || y <= TOP_BOUNDARY || y >= BOTTOM_BOUNDARY)
        timer = 20;
    
    if (timer == 20 && verify(o30_Player))
    {
        var tX = o30_Player.x + 16;
        var tY = o30_Player.y + 28;
        
        if (lured && verify(o30_Landmine))
        {
            tX = o30_Landmine.x;
            tY = o30_Landmine.y - 8;
        }
        
        moveDirection = scrJTopDown_AimAt(id, tX, tY, 0);
        rotateDirection = scrChoose(-1, 1);
        var otherEnemy = collision_line(x, y, tX, tY, o30__Enemy, 0, 1);
        
        if (otherEnemy)
            moveDirection += rotateDirection;
        
        if (moveDirection > 8)
            moveDirection -= 8;
        
        if (moveDirection < 1)
            moveDirection += 8;
        
        image_speed = 0.2;
    }
    
    if (timer == 50)
    {
        moveDirection = 0;
        scrJTopDown_Accelerate(id, moveDirection, 1, 1, false);
        image_speed = 0.05;
    }
    
    if (timer == 70 && verify(o30_Player))
    {
        var tX = o30_Player.x + 16;
        var tY = o30_Player.y + 28;
        moveDirection = scrJTopDown_AimAt(id, tX, tY, 0);
        moveDirection += scrChoose(-2, 2);
        
        if (lured && verify(o30_Landmine) && verify(o30_Game))
        {
            if (o30_Game.gear[o30_Game.LURE] > 0)
            {
                tX = o30_Landmine.x;
                tY = o30_Landmine.y - 8;
                moveDirection = scrJTopDown_AimAt(id, tX, tY, 0);
            }
        }
        
        if (moveDirection > 8)
            moveDirection -= 8;
        
        if (moveDirection < 1)
            moveDirection += 8;
        
        image_speed = 0.2;
    }
    
    if (timer == 100)
    {
        moveDirection = 0;
        scrJTopDown_Accelerate(id, moveDirection, 1, 1, false);
        timer = 0;
        image_speed = 0.05;
    }
    
    scrJTopDown_Accelerate(id, moveDirection, 0.4, 0, 1.2);
}

if (state == STOPPED)
{
    deltaX = 0;
    deltaY = 0;
    
    if (spawnTimer)
    {
        spawnTimer--;
        
        if (spawnTimer == 0)
            state = CHASE;
    }
}
