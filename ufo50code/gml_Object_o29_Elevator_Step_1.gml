if (!instance_exists(o29_Game))
    exit;

if (o29_Game.state == o29_Game.STATE_LEVEL_GEN)
    exit;

if (!scrOnScreenEx(96))
    exit;

if (instance_number(o29_LaserShot) > 0)
    exit;

weight = 0;
passengerNum = 0;
ds_list_clear(passengerList);
scr29_ElevatorAddAll(id);
targetHeight = startHeight + (weight * 16);

if (targetHeight > bottomHeight)
    targetHeight = bottomHeight;

if (y < targetHeight)
{
    var killedSomething = false;
    y++;
    
    if (!ds_list_empty(passengerList))
    {
        for (var i = 0; i < passengerNum; i++)
        {
            with (ds_list_find_value(passengerList, i))
            {
                elevatorY = 1;
                y++;
                aY = y;
                
                if (object_index != o29_PlayerDeadNoPlat)
                {
                    while (collision_rectangle(bbox_left, bbox_bottom - 1, bbox_right, bbox_bottom, other, false, false))
                    {
                        y--;
                        aY = y;
                    }
                }
                
                if (instance_place(x, y, o29_Spikes))
                {
                    if (object_index == o29_Player)
                    {
                        with (o29_Game)
                            scrSfx(soundDamage, 50, false, false);
                        
                        if (controller == 1)
                            scr29_Explode(s29_BodyPart);
                        else
                            scr29_Explode(s29_BodyPart2);
                        
                        instance_destroy();
                        killedSomething = true;
                    }
                    
                    if (object_index == o29_PlayerDie)
                    {
                        if (sprite_index == s29_PlayerDie)
                            scr29_Explode(s29_BodyPart);
                        else
                            scr29_Explode(s29_BodyPart2);
                        
                        instance_destroy();
                        killedSomething = true;
                    }
                    
                    if (object_index == o29_EnemyPatroller || object_index == o29_EnemyRammer || object_index == o29_EnemyRoller)
                    {
                        scr29_EnemyHit(99, true);
                        killedSomething = true;
                    }
                }
                
                if (instance_place(x, y - 3, o29_Spikes))
                {
                    if (object_index == o29_PlayerDeadNoPlat)
                    {
                        if (sprite_index == s29_PlayerDie)
                            scr29_Explode(s29_BodyPart);
                        else
                            scr29_Explode(s29_BodyPart2);
                        
                        instance_destroy();
                        killedSomething = true;
                    }
                }
            }
        }
        
        if (!killedSomething)
        {
            for (var i = 0; i < passengerNum; i++)
            {
                with (ds_list_find_value(passengerList, i))
                {
                    if (instance_place(x, y, o29_Spikes))
                    {
                        if (object_index == o29_PlayerStone || object_index == o29_GravityBlock)
                        {
                            with (o29_Game)
                                scrSfx(soundCrush[scrIRandomRange(0, 4)], 40);
                            
                            repeat (4)
                            {
                                var spikes = collision_rectangle(other.bbox_left, other.bbox_top, other.bbox_right, other.bbox_bottom + 8, o29_Spikes, 0, 0);
                                
                                with (spikes)
                                {
                                    scr29_Explode(s29_BodyPartStone);
                                    instance_destroy();
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

if (y > targetHeight)
{
    targetHeight = startHeight + (16 * passengerNum);
    
    if (targetHeight > bottomHeight)
        targetHeight = bottomHeight;
}

if (y > targetHeight)
{
    y--;
    
    if (!ds_list_empty(passengerList))
    {
        for (var i = 0; i < passengerNum; i++)
        {
            with (ds_list_find_value(passengerList, i))
            {
                elevatorY = -1;
                y--;
                aY = y;
            }
        }
    }
}
