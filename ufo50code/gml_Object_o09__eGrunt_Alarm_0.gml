animFrame += 1;

if (state >= 100)
{
    var attackOffY = 8;
    
    if (animState == UnknownEnum.Value_4 || animState == UnknownEnum.Value_5 || animState == UnknownEnum.Value_6)
    {
        if (animFrame == 1)
        {
            with (o09__Game)
                scrSfx(soundEnemyPunch, 30, false, false);
            
            if (faceLeft)
                obj = instance_create(x - 16, y - attackOffY, o09_EnemyHit);
            else
                obj = instance_create(x + 16, y - attackOffY, o09_EnemyHit);
            
            obj.owner = id;
            obj.damage = damage;
            obj.faceLeft = faceLeft;
            
            if (animState == UnknownEnum.Value_6)
                obj.knockdown = true;
        }
    }
    else if (animState == UnknownEnum.Value_12)
    {
        if (animFrame == 1)
        {
            if (type == ENEMY_BOMBER)
            {
                with (o09__Game)
                    scrSfx(soundThrowMolotov, 50, false, false);
                
                obj = instance_create(x, y, o09_iMolotov);
                obj.thrower = id;
                obj.throwerCount = 20;
                obj.grav = 0.1;
                
                if (instance_exists(player))
                {
                    obj.direction = point_direction(x, y, player.x, player.y);
                    
                    if (dist < 64)
                        obj.speed = 1;
                    else if (dist < 96)
                        obj.speed = 1.2;
                    else
                        obj.speed = 1.5;
                    
                    if (obj.hspeed < 0)
                        faceLeft = true;
                    else
                        faceLeft = false;
                }
                
                if (faceLeft)
                    obj.x = x - 16;
                else
                    obj.x = x + 16;
                
                obj.y = y;
                obj.z = 32;
                obj.zVel = 4;
                
                if (!instance_exists(player))
                {
                    if (faceLeft)
                        obj.hspeed = -2;
                    else
                        obj.hspeed = 2;
                }
            }
            else if (type == ENEMY_SMECK)
            {
                with (o09__Game)
                    scrSfx(soundThrowMolotov, 50, false, false);
                
                for (i = 0; i < 3; i++)
                {
                    obj = instance_create(x, y, o09_iMolotov);
                    obj.thrower = id;
                    obj.throwerCount = 20;
                    obj.grav = 0.1;
                    
                    if (faceLeft)
                        obj.x = x - 16;
                    else
                        obj.x = x + 16;
                    
                    obj.z = 24;
                    obj.zVel = 4;
                    
                    if (instance_exists(player))
                    {
                        if (y > player)
                            obj.direction = point_direction(x, y, player.x, player.y - (64 * i));
                        else
                            obj.direction = point_direction(x, y, player.x, player.y + (64 * i));
                        
                        if (dist < 64)
                            obj.speed = 1 + (0.2 * i);
                        else if (dist < 96)
                            obj.speed = 1.2 + (0.2 * i);
                        else
                            obj.speed = 1.5 + (0.2 * i);
                    }
                    else if (faceLeft)
                    {
                        obj.hspeed = -2 - (0.4 * i);
                    }
                    else
                    {
                        obj.hspeed = 2 + (0.4 * i);
                    }
                    
                    if (obj.vspeed > 0.25)
                        obj.vspeed = 0.25;
                }
            }
            else if (type == ENEMY_ALIEN)
            {
                with (o09__Game)
                    scrSfx(soundAlienShoot, 50, false, false);
                
                obj = instance_create(x, y, o09_iZap);
                obj.spinning = true;
                obj.thrower = id;
                obj.throwerCount = 20;
                obj.grav = 0;
                
                if (faceLeft)
                {
                    obj.x = x - 8;
                    obj.hspeed = -4;
                }
                else
                {
                    obj.x = x + 8;
                    obj.hspeed = 4;
                }
                
                obj.faceLeft = faceLeft;
                obj.y = y;
                obj.z = 24;
            }
            else if (type == ENEMY_KNIFER)
            {
                with (o09__Game)
                    scrSfx(soundThrowKnife, 50, false, false);
                
                obj = instance_create(x, y, o09_iKnife);
                obj.spinning = true;
                obj.thrower = id;
                obj.throwerCount = 20;
                obj.grav = 0;
                
                if (faceLeft)
                {
                    obj.x = x - 8;
                    obj.hspeed = -4;
                }
                else
                {
                    obj.x = x + 8;
                    obj.hspeed = 4;
                }
                
                obj.faceLeft = faceLeft;
                obj.y = y;
                obj.z = 24;
            }
            else if (type == ENEMY_SNAIL || type == ENEMY_MEGA)
            {
                with (o09__Game)
                    scrSfx(soundEnemyCloudSpit, 50, false, false);
                
                obj = instance_create(x, y - 16, o09__AcidPuddle);
                
                if (faceLeft)
                {
                    obj.x = x - 32;
                    obj.hspeed = -2;
                }
                else
                {
                    obj.x = x + 32;
                    obj.hspeed = 2;
                }
            }
        }
    }
}

if ((animStart + animFrame) > animEnd)
{
    animFrame = 0;
    
    if (animSpeed > 0)
    {
        if (animState == UnknownEnum.Value_4)
        {
            scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
            
            if (hitConfirm)
                combo += 1;
        }
        else if (animState == UnknownEnum.Value_5)
        {
            scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
            
            if (hitConfirm)
                combo += 1;
        }
        else if (animState == UnknownEnum.Value_6)
        {
            scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
            
            if (hitConfirm)
                combo += 1;
        }
        else if (animState == UnknownEnum.Value_13)
        {
            scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
        }
        else if (animState == UnknownEnum.Value_12)
        {
            scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
        }
        else if (animState == UnknownEnum.Value_20)
        {
            target = instance_nearest(x, y, oPlayer);
            
            if (instance_exists(target))
            {
                tx = x;
                ty = y;
                
                if (rand(1, 2) == 1)
                {
                    if (x > target.x)
                        x = target.x - 48 - rand(0, 32);
                    else
                        x = target.x + 48 + rand(0, 32);
                    
                    y = target.y + randSpace(16);
                }
                else
                {
                    x += randSpace(64);
                    y += randSpace(16);
                }
                
                if (instance_place(x, y, obj_floor))
                {
                    x = tx;
                    y = ty;
                }
                else if (x < (camera_get_view_x(view_get_camera(0)) + 8) || x > ((camera_get_view_x(view_get_camera(0)) + 384) - 8))
                {
                    x = tx;
                    y = ty;
                }
            }
            
            scr09_SetAnim(UnknownEnum.Value_21, 34, 37, 5);
        }
        else if (animState == UnknownEnum.Value_21)
        {
            scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
            state = 1;
            moveCount = 10;
        }
    }
}

alarm[0] = animSpeed;

enum UnknownEnum
{
    Value_0,
    Value_4 = 4,
    Value_5,
    Value_6,
    Value_12 = 12,
    Value_13,
    Value_20 = 20,
    Value_21
}
