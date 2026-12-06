if (z > 0 && z < 32 && abs(hspeed) >= 3 && thrower != other.id && scr09_CheckYAxis(y, other.y))
{
    if (other.animState != UnknownEnum.Value_13 && other.animState != UnknownEnum.Value_15 && other.animState != UnknownEnum.Value_17 && other.animState != UnknownEnum.Value_21 && other.zVel == 0 && other.hp > 0)
    {
        scr09_DoDamageToPlayer(other.id, damage);
        knockdown = true;
        scr09_HitSound(1);
        
        with (o09__Game)
        {
            if (hitStopCount == 0)
            {
                hitStopCount = hitStopCountMax;
                scrFFrame(8);
            }
        }
        
        if (!faceLeft)
            other.hspd = 1;
        else
            other.hspd = -1;
        
        with (other)
        {
            event_user(1);
            event_user(5);
        }
        
        if (hspeed > 0)
        {
            other.hspd = 2;
            hspeed = -2;
        }
        else
        {
            other.hspd = -2;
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
    Value_13 = 13,
    Value_15 = 15,
    Value_17 = 17,
    Value_21 = 21
}
