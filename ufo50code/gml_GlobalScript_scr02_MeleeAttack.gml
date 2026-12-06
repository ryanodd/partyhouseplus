function scr02_MeleeAttack(arg0)
{
    with (o02__UnitRed)
    {
        if (!arg0 || promoted)
        {
            var enemy = scr02_GetUnit(x + 48, y + 16, o02__UnitBlue);
            
            if (verify(enemy))
            {
                scr02_DoDamage(enemy, true);
                moving = false;
                
                if (hasSpear)
                    stabbing = true;
            }
        }
    }
    
    with (o02__UnitBlue)
    {
        if (!arg0 || promoted)
        {
            var enemy = scr02_GetUnit(x - 16, y + 16, o02__UnitRed);
            
            if (verify(enemy))
            {
                scr02_DoDamage(enemy, true);
                moving = false;
                
                if (hasSpear)
                    stabbing = true;
            }
        }
    }
}
