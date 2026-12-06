function scr02_DoDamage(arg0, arg1)
{
    if (!verify(arg0))
        return false;
    
    if (arg0.wingmen >= 3 && (arg0.type == RED_GRUNTS || arg0.type == BLUE_GRUNTS))
    {
        if (wingmen <= 2 || (type != RED_GRUNTS && type != BLUE_GRUNTS))
        {
            if (arg1)
                return false;
        }
    }
    
    if (damage > 0)
    {
        arg0.hp = max(0, arg0.hp - damage);
        arg0.hurt = 48;
        
        if (arg1)
            scrFX(s02_Slash, 0.2, arg0.x, arg0.y);
        
        arg0.hitBy[array_length(arg0.hitBy)] = id;
    }
    
    return true;
}
