if (other.animState != UnknownEnum.Value_13 && other.animState != UnknownEnum.Value_15 && other.animState != UnknownEnum.Value_17 && other.hp > 0 && other.visible && other.z < 8 && other.zVel == 0)
{
    if (!instance_exists(o09__Game))
        exit;
    
    with (o09__Game)
        scrSfx(soundIgnite[scrIRandom(2)], 50, false, false);
    
    scr09_DoDamageToPlayer(other.id, damage);
    
    if (o09__Game.hitStopCount == 0)
    {
        o09__Game.hitStopCount = o09__Game.hitStopCountMax;
        scrFFrame(8);
    }
    
    with (other)
    {
        flaming = true;
        event_user(0);
    }
    
    if (other.x > x && sprite_index != s09_Fire)
        other.hspd = throwSpeed;
    else
        other.hspd = -throwSpeed;
    
    with (other)
        event_user(1);
}

enum UnknownEnum
{
    Value_13 = 13,
    Value_15 = 15,
    Value_17 = 17
}
