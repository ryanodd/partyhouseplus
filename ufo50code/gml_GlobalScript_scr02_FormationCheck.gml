function scr02_FormationCheck()
{
    with (o02__UnitRed)
    {
        backup = 0;
        i = x - 32;
        
        while (i >= LEFT_EDGE)
        {
            var unitBehind = scr02_GetUnit(i + 16, y + 16, o02__UnitRed);
            
            if (verify(unitBehind))
                backup += 1;
            else
                break;
            
            i -= 32;
        }
    }
    
    with (o02__UnitBlue)
    {
        backup = 0;
        j = x + 32;
        
        while (j <= RIGHT_EDGE)
        {
            var unitBehind = scr02_GetUnit(j + 16, y + 16, o02__UnitBlue);
            
            if (verify(unitBehind))
                backup += 1;
            else
                break;
            
            j += 32;
        }
    }
    
    with (o02__UnitRed)
    {
        wingmen = 1;
        i = y - 32;
        
        while (i >= TOP_EDGE)
        {
            var unitAbove = scr02_GetUnit(x + 16, i + 16, o02__UnitRed);
            
            if (verify(unitAbove))
                wingmen += 1;
            else
                break;
            
            i -= 32;
        }
        
        i = y + 32;
        
        while (i <= BOTTOM_EDGE)
        {
            var unitBelow = scr02_GetUnit(x + 16, i + 16, o02__UnitRed);
            
            if (verify(unitBelow))
                wingmen += 1;
            else
                break;
            
            i += 32;
        }
    }
    
    with (o02__UnitBlue)
    {
        wingmen = 1;
        i = y - 32;
        
        while (i >= TOP_EDGE)
        {
            var unitAbove = scr02_GetUnit(x + 16, i + 16, o02__UnitBlue);
            
            if (verify(unitAbove))
                wingmen += 1;
            else
                break;
            
            i -= 32;
        }
        
        i = y + 32;
        
        while (i <= BOTTOM_EDGE)
        {
            var unitBelow = scr02_GetUnit(x + 16, i + 16, o02__UnitBlue);
            
            if (verify(unitBelow))
                wingmen += 1;
            else
                break;
            
            i += 32;
        }
    }
    
    global.solutionState = false;
    
    with (o02___Unit)
    {
        if (type == RED_GRUNTS || type == BLUE_GRUNTS)
        {
            if (wingmen >= 3)
                global.solutionState = true;
        }
    }
    
    return true;
}
