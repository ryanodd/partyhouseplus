function scr50_MakingSubChoice()
{
    var i;
    
    for (i = 0; i < action.NUM_STEPS; i++)
    {
        var buyType = params[i][0];
        
        if (buyType == -1)
            viable[i] = false;
        else
            viable[i] = true;
    }
    
    for (i = 0; i < action.NUM_STEPS; i++)
    {
        var buyType = params[i][0];
        
        if (buyType == -1)
            break;
    }
    
    var maxY = i;
    
    if (subY < maxY)
    {
        var reps = 0;
        
        while (!viable[subY])
        {
            subY++;
            
            if (subY > (maxY - 1))
                subY = 0;
            
            reps++;
            
            if (reps >= 4)
            {
                subY = maxY;
                break;
            }
        }
    }
    
    var originalSubY = subY;
    
    if (pressUp)
    {
        var loopCounter = 0;
        
        do
        {
            subY--;
            
            if (subY < 0)
                subY = maxY;
            
            if (subY == maxY)
                break;
            
            if (scr50_LoopIsStuck(loopCounter++, 10))
            {
                subY = maxY;
                break;
            }
        }
        until (viable[subY]);
    }
    
    if (pressDown)
    {
        var loopCounter = 0;
        
        do
        {
            subY++;
            
            if (subY > maxY)
                subY = 0;
            
            if (subY == maxY)
                break;
            
            if (scr50_LoopIsStuck(loopCounter++, 11))
            {
                subY = maxY;
                break;
            }
        }
        until (viable[subY]);
    }
    
    if (originalSubY != subY)
    {
        scr50_Sfx(soundNavi, 20);
        scr50_HoldFlicker();
    }
    else if (pressUp || pressDown)
    {
        scr50_HoldFlicker();
    }
    
    if (fire2pressed)
    {
        if (subY == maxY)
            return 2;
        else
            return 1;
    }
    
    if (fire1pressed)
        return 3;
    
    return 0;
}
