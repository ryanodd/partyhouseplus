if ((animState == UnknownEnum.Value_19 && other.z < 32) || (animState == UnknownEnum.Value_8 && zVel < 0 && z < 32 && other.z < 32 && other.zVel <= 0))
{
    if (other.animState != UnknownEnum.Value_13 && other.animState != UnknownEnum.Value_15 && other.animState != UnknownEnum.Value_17 && other.animState != UnknownEnum.Value_16 && scr09_CheckYAxis(y, other.y))
    {
        scr09_HitSound(0);
        var _damage = 16;
        
        if (type == ENEMY_SMECK)
            _damage = 40;
        else if (type == ENEMY_MEGA)
            _damage = 40;
        else if (type == ENEMY_OGRE)
            _damage = 25;
        
        scr09_DoDamageToPlayer(other.id, _damage);
        knockdown = true;
        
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
        {
            event_user(1);
            event_user(5);
        }
    }
}

enum UnknownEnum
{
    Value_8 = 8,
    Value_13 = 13,
    Value_15 = 15,
    Value_16,
    Value_17,
    Value_19 = 19
}
