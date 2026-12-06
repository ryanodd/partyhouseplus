if (other.animState != UnknownEnum.Value_15 && other.hp > 0 && other.z == 0)
{
    instance_create(other.x, other.y - 24, o09_fxBlood);
    
    if (other.x > x && sprite_index != s09_Fire)
    {
        with (other)
            scr09_ThrowChar(3, 0, 4, true);
        
        other.hspeed = throwSpeed;
    }
    else
    {
        with (other)
            scr09_ThrowChar(3, 0, 4, true);
        
        other.hspeed = throwSpeed;
    }
}

enum UnknownEnum
{
    Value_15 = 15
}
