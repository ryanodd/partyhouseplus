if (state == 1 && z > 0 && z < 32)
{
    if (other.animState != UnknownEnum.Value_13 && other.animState != UnknownEnum.Value_15 && other.animState != UnknownEnum.Value_17 && other.animState != UnknownEnum.Value_21 && other.zVel == 0 && other.hp > 0)
    {
        scr09_DoDamageToPlayer(other.id, damage);
        knockdown = true;
        
        if (o09__Game.hitStopCount == 0)
        {
            o09__Game.hitStopCount = o09__Game.hitStopCountMax;
            scrFFrame(8);
        }
        
        with (other)
        {
            if (!faceLeft)
                hspd = -1;
            else
                hspd = 1;
            
            event_user(1);
            event_user(5);
        }
        
        if (destroyOnHit)
            instance_destroy();
    }
}

enum UnknownEnum
{
    Value_13 = 13,
    Value_15 = 15,
    Value_17 = 17,
    Value_21 = 21
}
