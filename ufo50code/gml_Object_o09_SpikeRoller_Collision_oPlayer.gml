if (other.animState != UnknownEnum.Value_13 && other.animState != UnknownEnum.Value_15 && other.animState != UnknownEnum.Value_17 && other.z == 0 && other.hp > 0)
{
    scr09_HitSound(1);
    scr09_DoDamageToPlayer(other.id, 20);
    
    if (o09__Game.hitStopCount == 0)
    {
        o09__Game.hitStopCount = o09__Game.hitStopCountMax;
        scrFFrame(8);
    }
    
    with (other)
    {
        event_user(0);
        hspd = 4;
        event_user(1);
        event_user(5);
    }
}

enum UnknownEnum
{
    Value_13 = 13,
    Value_15 = 15,
    Value_17 = 17
}
