if (!onFire)
{
    if (!position_meeting(x + 8 + (16 * faceDirection), y + 8, oJPlat___Wall))
        timer++;
    else
        timer = 0;
    
    if (timer >= TIME_TO_SPAWN)
    {
        timer = scrIRandomRange(0, 360);
        var newThreat = ds_list_find_value(threatBag, threatIndex);
        var obj = instance_create(x + 8 + (16 * faceDirection), y + 8, newThreat);
        
        if (instance_exists(obj))
        {
            if (newThreat == o29_Fireball)
            {
                if (faceDirection == 1)
                    obj.direction = 0;
                else
                    obj.direction = 180;
                
                obj.speed = 3;
                obj.origin = id;
            }
            
            if (newThreat == o29_LaserShot)
            {
                with (o29_Game)
                    scrSfx(soundLaser, 45);
                
                obj.origin = id;
                obj.speed = 12;
                
                if (faceDirection == 1)
                    obj.direction = 0;
                else
                    obj.direction = 180;
            }
            
            if (newThreat == o29_Seed)
                scrJPlat_Accelerate(obj, scrChoose(2, 3), scrChoose(-1, -2, -3), faceDirection, false);
            
            if (newThreat == o29_EnemyFlyer)
            {
                obj.faceDirection = faceDirection;
                obj.origin = id;
            }
            
            if (newThreat == o29_EnemyRoller)
                obj.faceDirection = faceDirection;
            
            if (newThreat == o29_EnemyDragon)
                obj.faceDirection = faceDirection;
        }
        
        threatIndex++;
        
        if (threatIndex >= ds_list_size(threatBag))
        {
            threatIndex = 0;
            scrShuffle(threatBag);
        }
    }
}

if (onFire)
{
    if (scr29_Burn(BURN_TIME))
    {
        scr29_Explode(s29_Brick);
        instance_destroy();
        exit;
    }
    
    var bossDying = false;
    
    with (o29_BossMonster)
    {
        if (state == STATE_DYING)
            bossDying = true;
    }
    
    if ((burnCounter % 64) == 0 && !bossDying)
    {
        scr29_Shrapnel(s29_EnemyPart, x + 8, y + 8, 3, -2, 1, -4);
        instance_create(x + 8, y + 8, o29_PointScore);
    }
}
