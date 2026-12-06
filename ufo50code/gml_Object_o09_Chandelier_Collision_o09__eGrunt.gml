if (state == 1 && z > 0 && z < 32)
{
    if (other.animState != UnknownEnum.Value_15 && other.hp > 0)
    {
        if (o09__Game.hitStopCount == 0)
        {
            o09__Game.hitStopCount = o09__Game.hitStopCountMax;
            scrFFrame(8);
        }
        
        with (other)
            event_user(5);
        
        if (other.type == 0 && other.hasHead)
        {
            if (rand(1, 1) == 1)
            {
                scr09_DropItem(1, 3, other.id, -1, x, y, 32, rand(1, 3) / rand(1, 10), 0, rand(3, 4), 0.2);
                
                if (x > other.x)
                    obj.hspeed *= -1;
                
                other.hasHead = false;
                other.sprite_index = s09_eGruntNoHead;
            }
        }
        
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
        }
        
        if (x < other.x)
        {
            if (other.walkSpeed > 0)
                other.hspeed = 2;
        }
        else if (other.walkSpeed > 0)
        {
            other.hspeed = -2;
        }
        
        if (destroyOnHit)
            instance_destroy();
    }
}

enum UnknownEnum
{
    Value_15 = 15
}
