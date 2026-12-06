if (other.animState != UnknownEnum.Value_13 && other.animState != UnknownEnum.Value_15 && other.animState != UnknownEnum.Value_17 && other.animState != UnknownEnum.Value_16 && other.z == 0 && abs(y - other.y) < 24)
{
    scr09_HitSound(1);
    scr09_DoDamageToPlayer(other.id, damage);
    knockdown = true;
    
    if (o09__Game.hitStopCount == 0)
    {
        o09__Game.hitStopCount = o09__Game.hitStopCountMax;
        scrFFrame(8);
    }
    
    other.hspd = 2;
    
    if (other.y < (y + 4))
        other.vspd = -2;
    else
        other.vspd = 2;
    
    with (other)
    {
        flaming = true;
        event_user(1);
    }
}

enum UnknownEnum
{
    Value_13 = 13,
    Value_15 = 15,
    Value_16,
    Value_17
}
