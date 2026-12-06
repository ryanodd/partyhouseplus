event_inherited();

if (state == CHASE)
{
    timer++;
    
    if (x <= LEFT_BOUNDARY || x >= RIGHT_BOUNDARY || y <= TOP_BOUNDARY || y >= BOTTOM_BOUNDARY)
        timer = 20;
    
    if ((timer == 20 || timer == 70) && verify(o30_Player))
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
        var rotateDirection = scrChoose(-1, 1);
        var otherEnemy = collision_line(x, y, tX, tY, o30__Enemy, 0, 1);
        
        if (verify(otherEnemy))
            moveDirection += rotateDirection;
        
        if (moveDirection > 8)
            moveDirection -= 8;
        
        if (moveDirection < 1)
            moveDirection += 8;
    }
    
    if (timer == 120)
    {
        moveDirection = STOP;
        scrJTopDown_Accelerate(id, moveDirection, 1, 1, false);
        timer = 0;
    }
    else if (timer >= 20)
    {
        if (moveDirection)
            scrJTopDown_Accelerate(id, moveDirection, 0.2, 0, 0.8);
    }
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
