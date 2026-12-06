function scr02_AssassinThrow(arg0)
{
    with (o02___Unit)
    {
        if (!arg0 || promoted)
        {
            if (type == RED_ASSASSINS)
            {
                var enemy = -4;
                var friend = -4;
                var i = y - 32;
                
                while (i >= TOP_EDGE)
                {
                    enemy = scr02_GetUnit(x + 16, i + 16, o02__UnitBlue);
                    friend = scr02_GetUnit(x + 16, i + 16, o02__UnitRed);
                    
                    if (verify(friend) || verify(enemy))
                        break;
                    
                    i -= 32;
                }
                
                if (verify(enemy))
                {
                    with (o02_Game)
                        scrSfx(soundThrowDagger, 50);
                    
                    var dagger = instance_create(x + 16, y + 16, o02_Dagger);
                    
                    with (dagger)
                    {
                        team = RED;
                        moveDirection = UP;
                        shooter = other.id;
                    }
                }
                
                enemy = -4;
                friend = -4;
                i = y + 32;
                
                while (i <= BOTTOM_EDGE)
                {
                    enemy = scr02_GetUnit(x + 16, i + 16, o02__UnitBlue);
                    friend = scr02_GetUnit(x + 16, i + 16, o02__UnitRed);
                    
                    if (verify(friend) || verify(enemy))
                        break;
                    
                    i += 32;
                }
                
                if (verify(enemy))
                {
                    with (o02_Game)
                        scrSfx(soundThrowDagger, 50);
                    
                    var dagger = instance_create(x + 16, y + 16, o02_Dagger);
                    
                    with (dagger)
                    {
                        team = RED;
                        moveDirection = DOWN;
                        shooter = other.id;
                    }
                }
            }
            else if (type == BLUE_ASSASSINS)
            {
                var enemy = -4;
                var friend = -4;
                var i = y - 32;
                
                while (i >= TOP_EDGE)
                {
                    enemy = scr02_GetUnit(x + 16, i + 16, o02__UnitRed);
                    friend = scr02_GetUnit(x + 16, i + 16, o02__UnitBlue);
                    
                    if (verify(friend) || verify(enemy))
                        break;
                    
                    i -= 32;
                }
                
                if (verify(enemy))
                {
                    with (o02_Game)
                        scrSfx(soundThrowDagger, 50);
                    
                    var dagger = instance_create(x + 16, y + 16, o02_Dagger);
                    
                    with (dagger)
                    {
                        team = BLUE;
                        moveDirection = UP;
                        shooter = other.id;
                    }
                }
                
                enemy = -4;
                friend = -4;
                i = y + 32;
                
                while (i <= BOTTOM_EDGE)
                {
                    enemy = scr02_GetUnit(x + 16, i + 16, o02__UnitRed);
                    friend = scr02_GetUnit(x + 16, i + 16, o02__UnitBlue);
                    
                    if (verify(friend) || verify(enemy))
                        break;
                    
                    i += 32;
                }
                
                if (verify(enemy))
                {
                    with (o02_Game)
                        scrSfx(soundThrowDagger, 50);
                    
                    var dagger = instance_create(x + 16, y + 16, o02_Dagger);
                    
                    with (dagger)
                    {
                        team = BLUE;
                        moveDirection = DOWN;
                        shooter = other.id;
                    }
                }
            }
        }
    }
}
