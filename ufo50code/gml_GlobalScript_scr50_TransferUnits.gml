function scr50_TransferUnits()
{
    var loc = map[fromX][fromY];
    var preTotal = 0;
    
    for (var i = 0; i < NUM_UNITS; i++)
        preTotal += movingUnits[i];
    
    if (pressUp)
    {
        scr50_Sfx(soundNavi, 20);
        scr50_HoldFlicker();
        var loopCounter = 0;
        
        do
        {
            transY--;
            
            if (transY < 0)
                transY = NUM_UNITS;
            
            if (transY == NUM_UNITS)
                break;
            
            if (scr50_LoopIsStuck(loopCounter++, 12))
            {
                transY = NUM_UNITS;
                break;
            }
        }
        until (loc.units[transY]);
    }
    
    if (pressDown)
    {
        scr50_Sfx(soundNavi, 20);
        scr50_HoldFlicker();
        var loopCounter = 0;
        
        do
        {
            transY++;
            
            if (transY == NUM_UNITS)
                break;
            
            if (transY > NUM_UNITS)
                transY = 0;
            
            if (scr50_LoopIsStuck(loopCounter++, 13))
            {
                transY = NUM_UNITS;
                break;
            }
        }
        until (loc.units[transY]);
    }
    
    if (transY != NUM_UNITS)
    {
        if (pressLeft)
            holdLeftTimer = 0;
        
        if (holdLeft)
        {
            holdLeftTimer++;
            var freq = 24;
            
            if (holdLeftTimer >= 48)
                freq = 16;
            
            if (holdLeftTimer >= 80)
                freq = 8;
            
            if (holdLeftTimer >= 96)
                freq = 4;
            
            if ((holdLeftTimer % freq) == 0)
                pressLeft = true;
        }
        
        if (pressRight)
            holdRightTimer = 0;
        
        if (holdRight)
        {
            holdRightTimer++;
            var freq = 24;
            
            if (holdRightTimer >= 48)
                freq = 16;
            
            if (holdRightTimer >= 80)
                freq = 8;
            
            if (holdRightTimer >= 96)
                freq = 4;
            
            if ((holdRightTimer % freq) == 0)
                pressRight = true;
        }
        
        if (pressRight && (loc.units[transY] - movingUnits[transY]) > 0 && movingUnits[transY] < UNIT_MAX[transY])
            movingUnits[transY]++;
        
        if (pressLeft && movingUnits[transY] > 0)
            movingUnits[transY]--;
    }
    else
    {
        if (pressRight)
        {
            for (var i = 0; i < NUM_UNITS; i++)
                movingUnits[i] = min(loc.units[i], UNIT_MAX[i]);
        }
        
        if (pressLeft)
        {
            for (var i = 0; i < NUM_UNITS; i++)
                movingUnits[i] = 0;
        }
    }
    
    var postTotal = 0;
    
    for (var i = 0; i < NUM_UNITS; i++)
        postTotal += movingUnits[i];
    
    if (preTotal != postTotal)
    {
        scr50_Sfx(soundUnitTransfer, 30);
        scr50_HoldFlicker();
    }
    else if (pressRight || pressLeft)
    {
        scr50_HoldFlicker();
    }
}
