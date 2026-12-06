var _xv = camera_get_view_x(view_get_camera(0));

if (x < (_xv + 384) && x > _xv && z > 0 && z < 32 && abs(hspeed) >= 3 && thrower != other.id && other.z < 32 && (scr09_CheckYAxis(y, other.y) || other.object_index == o09_eAxerSit || other.object_index == o09_eGruntSit))
{
    if ((other.animState != UnknownEnum.Value_15 || sprite_index == s09_iBullet) && other.hp > 0)
    {
        if (other.sprite_index == s09_eGruntEat || other.sprite_index == s09_eGruntSit || other.sprite_index == s09_eAxerSit)
        {
            with (other)
                event_user(1);
        }
        
        with (o09__Game)
        {
            if (hitStopCount == 0)
            {
                hitStopCount = hitStopCountMax;
                scrFFrame(8);
            }
        }
        
        with (other)
            event_user(5);
        
        hp -= 1;
        
        if (hp <= 0)
        {
            floorCount = floorCountDead;
            alarm[11] = blinkTime;
            hittable = false;
        }
        
        if (sprite_index == s09_iBullet && point_distance(thrower.x, thrower.y, other.x, other.y) < 64 && other.hp <= 10)
        {
            with (other)
            {
                event_user(0);
                instance_destroy();
            }
        }
        else
        {
            scr09_HitSound(1);
            
            with (other)
            {
                hp -= 3;
                scr09_SetAnim(UnknownEnum.Value_15, 17, 17, -1);
                state = 0;
                vspeed = 0;
                
                if (walkSpeed > 0)
                    zVel = 4;
                
                if (hp <= 0)
                {
                    floorCount = floorCountDead;
                    alarm[11] = blinkTime;
                }
                else
                {
                    floorCount = floorCountHurt;
                }
                
                if (type == ENEMY_SHOTTY)
                    event_user(10);
            }
        }
        
        if (x < other.x)
        {
            if (other.walkSpeed > 0)
                other.hspeed = 2;
            
            hspeed = -2;
        }
        else
        {
            if (other.walkSpeed > 0)
                other.hspeed = -2;
            
            hspeed = 2;
        }
        
        if (destroyOnHit || grav == 0)
        {
            if (explode == 1)
                scr09_CreateExplosion(x, y);
            
            instance_destroy();
        }
    }
}

enum UnknownEnum
{
    Value_15 = 15
}
