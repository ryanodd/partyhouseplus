if (!instance_exists(o09__Game))
    exit;

if (other.animState != UnknownEnum.Value_13 && other.animState != UnknownEnum.Value_15 && other.animState != UnknownEnum.Value_17 && other.animState != UnknownEnum.Value_21 && other.z < 8 && other.zVel == 0 && other.hp > 0 && scr09_CheckYAxis(y, other.y))
{
    scr09_DoDamageToPlayer(other.id, damage);
    
    if (other.hp < 1 || other.fallCount > 25 || other.z != 0)
        knockdown = true;
    
    if (knockdown)
    {
        scr09_HitSound(1);
        
        if (o09__Game.hitStopCount == 0)
        {
            o09__Game.hitStopCount = o09__Game.hitStopCountMax;
            scrFFrame(8);
        }
        
        if (!faceLeft)
            other.hspd = 1;
        else
            other.hspd = -1;
        
        with (other)
            event_user(1);
    }
    else
    {
        scr09_HitSound(0);
    }
    
    with (other)
        event_user(5);
    
    with (owner)
    {
        hitConfirm = true;
        comboCount = comboCountMax;
    }
}

enum UnknownEnum
{
    Value_13 = 13,
    Value_15 = 15,
    Value_17 = 17,
    Value_21 = 21
}
