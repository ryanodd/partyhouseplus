function scr35_GetWaitInput()
{
    if (gameState != UnknownEnum.Value_0)
        exit;
    
    scrGetInput(0);
    
    if (inputDelay > 0)
    {
        if (!fire2)
        {
            waitCount = 0;
            spellTime = 0;
            
            if (!instance_exists(o35__Enemy))
                gameState = UnknownEnum.Value_0;
            else
                gameState = UnknownEnum.Value_1;
        }
        
        exit;
    }
    
    if (gameState == UnknownEnum.Value_0 && !instance_exists(o35__Enemy) && fire2 && waitCount > 0)
    {
        waitCount++;
        
        if (waitCount > waitDelay)
        {
            inputDelay = round(waitCountDuration);
            gameState = UnknownEnum.Value_0;
            spellTime = 10;
            inputDelayMessage = scrString("waiting");
            waitCount = -1;
            return true;
        }
    }
    
    if (gameState == UnknownEnum.Value_0 && waitCount == -1)
    {
        moved = true;
        waitCount = waitDelay + 1;
        spellTime = -2;
        spellPosCount = 1;
        turnTickCount = max(10, turnTickCount + 10);
        
        if (turnTickCount > 10)
            turnTickCount = 10 + (turnTickCount % 10);
        
        return true;
    }
    
    return false;
}

enum UnknownEnum
{
    Value_0,
    Value_1
}
