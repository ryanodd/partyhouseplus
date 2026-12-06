event_inherited();

if (state == CHASE)
{
    timer++;
    
    if (x <= LEFT_BOUNDARY || x >= RIGHT_BOUNDARY || y <= TOP_BOUNDARY || y >= BOTTOM_BOUNDARY)
        timer = 16;
    
    rotateTimer++;
    
    if (rotateTimer >= 80)
    {
        rotateTimer = 0;
        rotateDirection = scrChoose(-1, 1);
    }
    
    if (timer >= 16 && verify(o30_Player))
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
        var otherEnemy = collision_line(x, y, tX, tY, o30__Enemy, 0, 1);
        
        if (verify(otherEnemy))
            moveDirection += rotateDirection;
        
        if (moveDirection > 8)
            moveDirection -= 8;
        
        if (moveDirection < 1)
            moveDirection += 8;
        
        timer = 0;
    }
    
    if (moveDirection)
        scrJTopDown_Accelerate(id, moveDirection, 0.3, 0, 1.1);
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
