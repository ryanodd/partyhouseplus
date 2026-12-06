SUB_INIT = 0;
SUB_NAV = 1;
SUB_BUFFER = 2;
SUB_GOTO = 3;

if (substate == SUB_INIT)
{
    scrSwitchSub(SUB_NAV);
}
else if (substate == 1)
{
    var _menuMin = 0;
    var _menuMax = 3;
    
    if (pressUp || pressDown)
    {
        scrSfx(soundMenuNavi, 20);
        
        if (pressUp)
            menuY--;
        
        if (pressDown)
            menuY++;
        
        if (menuY < _menuMin)
            menuY = _menuMax;
        
        if (menuY > _menuMax)
            menuY = _menuMin;
    }
    
    if (fire2pressed)
    {
        scrSfx(soundMenuSelect, 30);
        scrSwitchSub(SUB_BUFFER);
    }
}
else if (substate == SUB_BUFFER)
{
    scrTransition(-1, 30, 0, -1000, false);
    scrSwitchSub(SUB_GOTO);
}
else if (substate == SUB_GOTO)
{
    if (scrTransitionDone())
    {
        if (menuY == 0)
        {
            scrSwitchState(STATE_HOW_TO_PLAY);
        }
        else if (menuY == 1)
        {
            mode = MODE_CAMPAIGN;
            lvl = 1;
            
            while (levelsComplete[lvl] && lvl < SINGLE_PLAYER_LEVELS)
                lvl++;
            
            scrSwitchState(STATE_LEVEL_SELECT);
        }
        else if (menuY == 2)
        {
            lvl = SINGLE_PLAYER_LEVELS + 1;
            mode = MODE_RANKED;
            scrSwitchState(STATE_RANKED);
        }
        else if (menuY == 3)
        {
            lvl = SINGLE_PLAYER_LEVELS + 2;
            mode = MODE_ENDLESS;
            scrSwitchState(STATE_LEVEL_GEN);
        }
    }
}
