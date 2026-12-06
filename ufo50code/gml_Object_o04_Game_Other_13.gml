if (substate == 0)
{
    cursorX = 0;
    substate = 1;
    
    if (global.attractMode)
    {
        scrExitToTitleScreen();
        exit;
    }
}

if (matchOver == DIED)
{
    if (pressLeft || pressRight)
    {
        scrSfx(soundNavi, 20);
        
        if (pressRight)
            cursorX = scrPlusWrap(cursorX, 2);
        
        if (pressLeft)
        {
            cursorX--;
            
            if (cursorX < 0)
                cursorX = 2;
        }
    }
    
    if (fire2pressed)
    {
        scrSfx(soundSelect, 25);
        
        if (cursorX == 0)
        {
            repeat (3)
            {
                if (!ds_stack_empty(undoList))
                {
                    var _state;
                    
                    if (ds_stack_size(undoList) > 1)
                        _state = ds_stack_pop(undoList);
                    else
                        _state = ds_stack_top(undoList);
                    
                    scr04_LoadGameState(_state);
                    _state = undefined;
                }
            }
            
            scr04_ChangeState(STATE_PLAY);
            matchOver = false;
            birdTimer = 0;
            
            if (lvl != 15)
                scrBGM(bgm04_gameplay);
        }
        else if (cursorX == 1)
        {
            scr04_ChangeState(STATE_LEVEL_GEN);
        }
        else if (cursorX == 2)
        {
            scr04_ChangeState(STATE_MAP_SCREEN);
        }
    }
}
else if (matchOver == HOME)
{
    if (tStinger++ >= 240)
    {
        var per = (fruits * FRUIT_PERCENT) + (rescuedBaby * BABY_PERCENT) + ESCAPE_PERCENT;
        
        if (per > levelPercent[lvl])
            levelPercent[lvl] = per;
        
        var node = instance_position(mapX, mapY, o04_Node);
        scr04_UnlockNode(node, true);
        var cherryPercent = 0;
        
        for (var i = 1; i <= NUM_LEVELS; i++)
            cherryPercent += levelPercent[i];
        
        cherryPercent = round((cherryPercent / (100 * NUM_LEVELS)) * 100);
        
        if (cherryPercent == 100)
            scrWin(global.CHERRY_WIN);
        
        if (cherryPercent >= GARDEN_GOAL)
            scrWin(global.GARDEN_WIN);
        
        scrSaveGame(0);
        scr04_ChangeState(STATE_MAP_SCREEN);
    }
}
