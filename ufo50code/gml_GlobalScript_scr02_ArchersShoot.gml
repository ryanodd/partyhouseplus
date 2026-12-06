function scr02_ArchersShoot(arg0)
{
    with (o02___Unit)
    {
        if (!arg0 || promoted)
        {
            if (type == RED_ARCHERS)
            {
                var clearShot = false;
                var enemy = scr02_GetUnit(x + 32 + 16, y + 16, o02__UnitBlue);
                var friend = scr02_GetUnit(x + 32 + 16, y + 16, o02__UnitRed);
                
                if (verify(enemy) || verify(friend))
                {
                    clearShot = false;
                }
                else
                {
                    i = x + 64;
                    
                    while (i <= RIGHT_EDGE)
                    {
                        enemy = scr02_GetUnit(i + 16, y + 16, o02__UnitBlue);
                        
                        if (verify(enemy))
                        {
                            clearShot = true;
                            break;
                        }
                        
                        friend = scr02_GetUnit(i + 16, y + 16, o02__UnitRed);
                        
                        if (verify(friend))
                        {
                            clearShot = false;
                            break;
                        }
                        
                        i += 32;
                    }
                }
                
                if (clearShot)
                {
                    moving = false;
                    
                    with (o02_Game)
                        scrSfx(soundShootArrow, 50);
                    
                    var arrow = instance_create(x, y, o02_Arrow);
                    
                    with (arrow)
                    {
                        team = other.team;
                        shooter = other.id;
                    }
                }
            }
            else if (type == BLUE_ARCHERS)
            {
                var clearShot = false;
                var enemy = scr02_GetUnit((x - 32) + 16, y + 16, o02__UnitRed);
                var friend = scr02_GetUnit((x - 32) + 16, y + 16, o02__UnitBlue);
                
                if (verify(enemy) || verify(friend))
                {
                    clearShot = false;
                }
                else
                {
                    i = x - 64;
                    
                    while (i >= LEFT_EDGE)
                    {
                        enemy = scr02_GetUnit(i + 16, y + 16, o02__UnitRed);
                        
                        if (verify(enemy))
                        {
                            clearShot = true;
                            break;
                        }
                        
                        friend = scr02_GetUnit(i + 16, y + 16, o02__UnitBlue);
                        
                        if (verify(friend))
                        {
                            clearShot = false;
                            break;
                        }
                        
                        i -= 32;
                    }
                }
                
                if (clearShot)
                {
                    moving = false;
                    
                    with (o02_Game)
                        scrSfx(soundShootArrow, 50);
                    
                    var arrow = instance_create(x, y, o02_Arrow);
                    
                    with (arrow)
                    {
                        team = other.team;
                        shooter = other.id;
                    }
                }
            }
        }
    }
}
