event_inherited();

if (state == CHASE)
{
    timer++;
    
    if (x <= LEFT_BOUNDARY || x >= RIGHT_BOUNDARY || y <= TOP_BOUNDARY || y >= BOTTOM_BOUNDARY)
        timer = 280;
    
    if ((timer == 1 || timer == 140) && verify(o30_Player))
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
    }
    
    if (timer == 280 && verify(o30_Player))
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
    
    if ((timer == 100 || timer == 240) && verify(o30_Player))
    {
        scrSfx(o30_Game.soundEnemyShot, 55);
        var tX = o30_Player.x + 16;
        var tY = o30_Player.y + 20;
        var proj = instance_create(x, y - 10, o30_EnemyProjectile);
        
        with (proj)
        {
            var fireDir = point_direction(x, y, tX, tY);
            fireDir = round(fireDir / 15) * 15;
            var fireSpd = 2.2;
            deltaX = fireSpd * dcos(fireDir);
            deltaY = -fireSpd * dsin(fireDir);
        }
    }
    
    if (timer == 70 || timer == 210 || timer == 350)
    {
        moveDirection = 0;
        scrJTopDown_Accelerate(id, moveDirection, 1, 1, false);
        sprite_index = s30_Toucan;
        image_speed = 0;
        image_index = 0;
    }
    else if (timer == 100 || timer == 240)
    {
        moveDirection = 0;
        scrJTopDown_Accelerate(id, moveDirection, 1, 1, false);
        sprite_index = s30_ToucanFire;
        image_speed = 0;
        image_index = 0;
    }
    else if ((timer >= 1 && timer < 70) || (timer >= 140 && timer < 210) || (timer >= 280 && timer < 350))
    {
        if (moveDirection)
            scrJTopDown_Accelerate(id, moveDirection, 0.2, 0, 0.8);
        
        sprite_index = s30_Toucan;
        image_speed = 0.2;
    }
    
    if (timer >= 420)
        timer = 0;
    
    if (verify(o30_Player))
    {
        var tX = o30_Player.x + 16;
        
        if (lured && verify(o30_Landmine) && verify(o30_Game))
        {
            if (o30_Game.gear[o30_Game.LURE] > 0)
                tX = o30_Landmine.x;
        }
        
        if (x <= tX)
            image_xscale = abs(image_xscale);
        else
            image_xscale = -1 * abs(image_xscale);
    }
}

if (state == STOPPED)
{
    deltaX = 0;
    deltaY = 0;
    image_speed = 0;
    image_index = 0;
    
    if (spawnTimer)
    {
        spawnTimer--;
        
        if (spawnTimer == 0)
            state = CHASE;
    }
}
