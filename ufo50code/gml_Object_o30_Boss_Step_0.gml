event_inherited();

if (state == ACTIVE)
{
    timer++;
    
    if (timer > 470)
        timer = 0;
    
    if (x <= LEFT_BOUNDARY)
    {
        x = LEFT_BOUNDARY;
        deltaX = abs(deltaX);
        
        if (moveDirection == 4)
            moveDirection = 2;
        
        if (moveDirection == 5)
            moveDirection = 1;
        
        if (moveDirection == 6)
            moveDirection = 8;
    }
    
    if (x >= RIGHT_BOUNDARY)
    {
        x = RIGHT_BOUNDARY;
        deltaX = -abs(deltaX);
        
        if (moveDirection == 2)
            moveDirection = 4;
        
        if (moveDirection == 1)
            moveDirection = 5;
        
        if (moveDirection == 8)
            moveDirection = 6;
    }
    
    if (y <= TOP_BOUNDARY)
    {
        y = TOP_BOUNDARY;
        deltaY = abs(deltaY);
        
        if (moveDirection == 4)
            moveDirection = 6;
        
        if (moveDirection == 3)
            moveDirection = 7;
        
        if (moveDirection == 2)
            moveDirection = 8;
    }
    
    if (y >= BOTTOM_BOUNDARY)
    {
        y = BOTTOM_BOUNDARY;
        deltaY = -abs(deltaY);
        
        if (moveDirection == 6)
            moveDirection = 4;
        
        if (moveDirection == 7)
            moveDirection = 3;
        
        if (moveDirection == 8)
            moveDirection = 2;
    }
    
    if (timer >= 0 && timer < 50)
    {
    }
    
    if (timer >= 50 && timer < 200 && verify(o30_Player))
    {
        var tX = o30_Player.x + 16;
        var tY = o30_Player.y + 20;
        
        if (timer == 100 || timer == 140 || timer == 180)
        {
            scrSfx(o30_Game.soundEnemyShot, 55);
            var proj = instance_create(x, y - 10, o30_EnemyProjectile);
            
            with (proj)
            {
                var fireDir = point_direction(x, y, tX, tY);
                fireDir = round(fireDir / 15) * 15;
                var fireSpd = 2.4;
                deltaX = fireSpd * dcos(fireDir);
                deltaY = -fireSpd * dsin(fireDir);
            }
        }
    }
    
    if (timer >= 200 && timer < 250)
    {
    }
    
    if (timer >= 250 && timer < 300)
    {
        if (timer == 250)
            moveDirection = scrIRandomRange(1, 8);
        
        scrJTopDown_Accelerate(id, moveDirection, 0.2, 0, 1);
    }
    
    if (timer >= 300 && timer < 350)
    {
        if (timer == 300 && verify(o30_Player))
        {
            var tX = o30_Player.x + 16;
            var tY = o30_Player.y + 20;
            moveDirection = scrJTopDown_AimAt(id, tX, tY, 0);
        }
        
        if (lured && verify(o30_Landmine) && verify(o30_Game))
        {
            if (o30_Game.gear[o30_Game.LURE] > 0)
            {
                var tX = o30_Landmine.x;
                var tY = o30_Landmine.y - 8;
                moveDirection = scrJTopDown_AimAt(id, tX, tY, 0);
            }
        }
        
        scrJTopDown_Accelerate(id, moveDirection, 0.1, 0, 3);
    }
    
    if (timer >= 350 && timer < 400)
    {
    }
    
    if (timer >= 400 && timer < 470)
    {
        if (timer == 430)
        {
            scrSfx(o30_Game.soundBossSpawn, 56);
            var spawn = instance_create(x - 48, y + 32, o30_BossSpawn);
            
            with (spawn)
                harmlessTimer = 40;
        }
        
        if (timer == 460)
        {
            scrSfx(o30_Game.soundBossSpawn, 56);
            var spawn = instance_create(x + 48, y + 32, o30_BossSpawn);
            
            with (spawn)
                harmlessTimer = 40;
        }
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
            state = ACTIVE;
    }
}
