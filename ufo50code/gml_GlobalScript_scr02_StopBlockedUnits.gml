function scr02_StopBlockedUnits()
{
    for (var i = RIGHT_EDGE; i >= LEFT_EDGE; i -= 32)
    {
        with (o02__UnitRed)
        {
            if (moving)
            {
                if (x == i)
                {
                    var friend = scr02_GetUnit(x + 48, y + 16, o02__UnitRed);
                    
                    if (verify(friend))
                    {
                        if (friend.moving == false)
                            moving = false;
                    }
                    else
                    {
                        var enemy = scr02_GetUnit(x + 48, y + 16, o02__UnitBlue);
                        
                        if (verify(enemy))
                            moving = false;
                    }
                }
            }
        }
    }
    
    for (var i = LEFT_EDGE; i <= RIGHT_EDGE; i += 32)
    {
        with (o02__UnitBlue)
        {
            if (moving)
            {
                if (x == i)
                {
                    var friend = scr02_GetUnit(x - 16, y + 16, o02__UnitBlue);
                    
                    if (verify(friend))
                    {
                        if (friend.moving == false)
                            moving = false;
                    }
                    else
                    {
                        var enemy = scr02_GetUnit(x - 16, y + 16, o02__UnitRed);
                        
                        if (verify(enemy))
                            moving = false;
                    }
                }
            }
        }
    }
}
