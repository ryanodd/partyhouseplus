if (subState == 0)
{
    scrBGM(bgm33_map);
    subState = 1;
    scrTransition(15, 32, 0, -1, true);
    var dc = instance_create(0, 0, oDCut);
    
    with (dc)
    {
        style = 2;
        fontType = -1;
        fontCustom = other.fontFancy;
        scrollX = 216;
        scrollLines = 40;
        scrollMax = scrollLines;
        scrollSpeed = 0.15;
        skippable = false;
        
        for (var n = 0; n < scrollLines; n++)
        {
            strScroll[n] = scrStringManual("game_credits_33_" + string(n + 1), 0);
            strScroll[n] = string_replace(strScroll[n], "*", "  ");
        }
    }
    
    cutUnitType = 1;
    cutUnit = scr33_CreateUnit(cutUnitType, 1, 96, 88);
}

if (subState == 1)
{
    stateTimer++;
    
    if (stateTimer >= floor(4500 / (UC_NUM_ALL_UNITS + 1)))
    {
        with (cutUnit)
            instance_destroy();
        
        cutUnitType++;
        stateTimer = 0;
        
        if (cutUnitType == (UC_NUM_ALL_UNITS + 1))
        {
            subState = 2;
            exit;
        }
        
        cutUnit = scr33_CreateUnit(cutUnitType, 1, 96, 88);
    }
}

if (subState == 2)
{
    if (!instance_exists(oDCut))
    {
        stateTimer++;
        
        if (stateTimer >= 64)
        {
            muteBGM();
            futureState = STATE_MODE_SELECT;
        }
    }
}
