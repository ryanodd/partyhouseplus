SUB_INIT = 0;
SUB_NAV = 1;
SUB_SELECT1 = 2;
SUB_SELECT2 = 3;
SUB_EXIT1 = 4;
SUB_EXIT2 = 5;

if (substate == SUB_INIT)
{
    scrSwitchSub(SUB_NAV);
    selX[RED] = 0;
    selY[RED] = 0;
    selX[BLUE] = 0;
    selY[BLUE] = 1;
    selIndex[RED] = -4;
    selIndex[BLUE] = -4;
}
else if (substate == SUB_NAV)
{
    if (pressLeft && selY[RED] == 0)
    {
        if (lvl > 1)
        {
            scrSfx(soundMenuNavi, 20);
            lvl--;
        }
    }
    
    canAdvance = true;
    
    if (players == 1 && !levelsComplete[lvl])
        canAdvance = false;
    
    if (pressRight && selY[RED] == 0 && canAdvance)
    {
        if (lvl < TOTAL_LEVELS)
        {
            scrSfx(soundMenuNavi, 20);
            lvl++;
        }
    }
    
    if (fire2pressed && selY[RED] == 0)
    {
        scrSfx(soundMenuSelect, 30);
        scrSwitchSub(SUB_SELECT1);
        exit;
    }
    
    if (fire1pressed && players == 1)
    {
        scrSfx(soundMenuBackout, 30);
        scrSwitchSub(SUB_EXIT1);
        exit;
    }
    
    if (pressDown && players == 2 && lvl == TOTAL_LEVELS)
    {
        scrSfx(soundMenuUnitCycle, 80);
        
        for (var i = 0; i < 4; i++)
        {
            customRandom[RED][2 * i] = scrChoose(0, 1, 2, 3, 4, 5, 7);
            
            if (scrChoose(1, 3) <= 2)
                customRandom[RED][(2 * i) + 1] = customRandom[RED][2 * i];
            else
                customRandom[RED][(2 * i) + 1] = scrChoose(0, 1, 2, 3, 4, 5, 7);
        }
        
        for (var i = 0; i < 4; i++)
        {
            customRandom[BLUE][2 * i] = scrChoose(8, 9, 10, 11, 12, 13, 15);
            
            if (scrChoose(1, 3) <= 2)
                customRandom[BLUE][(2 * i) + 1] = customRandom[BLUE][2 * i];
            else
                customRandom[BLUE][(2 * i) + 1] = scrChoose(8, 9, 10, 11, 12, 13, 15);
        }
    }
    
    if (players == 2 && lvl == (TOTAL_LEVELS - 1))
    {
        if (fire1pressed || fire2pressed)
        {
            flickerCustom[0] = true;
            flickerCustomTimer[0] = 0;
        }
        else if ((pressLeft || pressRight) && selY[RED] == 3)
        {
            flickerCustom[0] = true;
            flickerCustomTimer[0] = 0;
        }
        else if (pressLeft || pressRight || pressDown || pressUp)
        {
            flickerCustom[0] = false;
            flickerCustomTimer[0] = 0;
        }
        
        if (pressDown)
        {
            scrSfx(soundMenuUnitNavi, 15);
            selY[RED]++;
            
            if (selY[RED] > 3)
                selY[RED] = 0;
            
            if (selY[RED] == 0)
            {
                scrSfx(soundMenuNavi, 20);
                selX[RED] = 0;
                selY[BLUE] = 1;
            }
        }
        else if (pressUp)
        {
            scrSfx(soundMenuUnitNavi, 15);
            selY[RED]--;
            
            if (selY[RED] < 0)
                selY[RED] = 3;
            
            if (selY[RED] == 0)
            {
                scrSfx(soundMenuNavi, 20);
                selX[RED] = 0;
                selY[BLUE] = 1;
            }
        }
        
        if (selY[RED] > 0 && selY[RED] < 3)
        {
            if (pressLeft)
            {
                scrSfx(soundMenuUnitNavi, 15);
                selX[RED]++;
                
                if (selX[RED] > 3)
                    selX[RED] = 0;
            }
            else if (pressRight)
            {
                scrSfx(soundMenuUnitNavi, 15);
                selX[RED]--;
                
                if (selX[RED] < 0)
                    selX[RED] = 3;
            }
            
            selIndex[RED] = ((selY[RED] * 4) + selX[RED]) - 4;
            
            if (fire2pressed)
            {
                scrSfx(soundMenuUnitCycle, 20);
                custom[RED][selIndex[RED]]++;
                
                if (custom[RED][selIndex[RED]] > RED_SHIELDMEN)
                    custom[RED][selIndex[RED]] = RED_GRUNTS;
            }
            else if (fire1pressed)
            {
                scrSfx(soundMenuUnitCycle, 20);
                custom[RED][selIndex[RED]]--;
                
                if (custom[RED][selIndex[RED]] < RED_GRUNTS)
                    custom[RED][selIndex[RED]] = RED_SHIELDMEN;
            }
        }
        else if (selY[RED] == 3)
        {
            var _hpPrevious = levels[lvl][RED_HP];
            selIndex[RED] = -4;
            
            if (fire2pressed || pressLeft)
                levels[lvl][RED_HP]++;
            else if (fire1pressed || pressRight)
                levels[lvl][RED_HP]--;
            
            if (levels[lvl][RED_HP] < 1)
                levels[lvl][RED_HP] = 5;
            
            if (levels[lvl][RED_HP] > 5)
                levels[lvl][RED_HP] = 1;
            
            if (levels[lvl][RED_HP] != _hpPrevious)
                scrSfx(soundMenuHPCycle, 20);
        }
        else
        {
            selIndex[RED] = -4;
        }
        
        if (selY[RED] > 0)
        {
            scrGetInput(1);
            
            if (fire1pressed || fire2pressed)
            {
                flickerCustom[1] = true;
                flickerCustomTimer[1] = 0;
            }
            else if ((pressLeft || pressRight) && selY[BLUE] == 3)
            {
                flickerCustom[1] = true;
                flickerCustomTimer[1] = 0;
            }
            else if (pressLeft || pressRight || pressDown || pressUp)
            {
                flickerCustom[1] = false;
                flickerCustomTimer[1] = 0;
            }
            
            if (pressDown)
            {
                scrSfx(soundMenuUnitNavi, 15);
                selY[BLUE]++;
                
                if (selY[BLUE] > 3)
                    selY[BLUE] = 1;
                
                if (selY[BLUE] == 0)
                    selX[BLUE] = 0;
            }
            else if (pressUp)
            {
                scrSfx(soundMenuUnitNavi, 15);
                selY[BLUE]--;
                
                if (selY[BLUE] < 1)
                    selY[BLUE] = 3;
                
                if (selY[BLUE] == 0)
                    selX[BLUE] = 0;
            }
            
            if (selY[BLUE] > 0 && selY[BLUE] < 3)
            {
                if (pressRight)
                {
                    scrSfx(soundMenuUnitNavi, 15);
                    selX[BLUE]++;
                    
                    if (selX[BLUE] > 3)
                        selX[BLUE] = 0;
                }
                else if (pressLeft)
                {
                    scrSfx(soundMenuUnitNavi, 15);
                    selX[BLUE]--;
                    
                    if (selX[BLUE] < 0)
                        selX[BLUE] = 3;
                }
                
                selIndex[BLUE] = ((selY[BLUE] * 4) + selX[BLUE]) - 4;
                
                if (fire2pressed)
                {
                    scrSfx(soundMenuUnitCycle, 20);
                    custom[BLUE][selIndex[BLUE]]++;
                    
                    if (custom[BLUE][selIndex[BLUE]] > BLUE_SHIELDMEN)
                        custom[BLUE][selIndex[BLUE]] = BLUE_GRUNTS;
                }
                else if (fire1pressed)
                {
                    scrSfx(soundMenuUnitCycle, 20);
                    custom[BLUE][selIndex[BLUE]]--;
                    
                    if (custom[BLUE][selIndex[BLUE]] < BLUE_GRUNTS)
                        custom[BLUE][selIndex[BLUE]] = BLUE_SHIELDMEN;
                }
            }
            else if (selY[BLUE] == 3)
            {
                var _hpPrevious = levels[lvl][BLUE_HP];
                selIndex[BLUE] = -4;
                
                if (fire2pressed || pressRight)
                    levels[lvl][BLUE_HP]++;
                else if (fire1pressed || pressLeft)
                    levels[lvl][BLUE_HP]--;
                
                if (levels[lvl][BLUE_HP] < 1)
                    levels[lvl][BLUE_HP] = 5;
                
                if (levels[lvl][BLUE_HP] > 5)
                    levels[lvl][BLUE_HP] = 1;
                
                if (levels[lvl][BLUE_HP] != _hpPrevious)
                    scrSfx(soundMenuHPCycle, 20);
            }
            else
            {
                selIndex[BLUE] = -4;
            }
        }
    }
}
else if (substate == SUB_SELECT1)
{
    scrTransition(-1, 30, 0, -1000, false);
    scrSwitchSub(SUB_SELECT2);
}
else if (substate == SUB_SELECT2)
{
    if (scrTransitionDone())
        scrSwitchState(STATE_LEVEL_GEN);
}
else if (substate == SUB_EXIT1)
{
    scrTransition(-1, 30, 0, -1000, false);
    scrSwitchSub(SUB_EXIT2);
}
else if (substate == SUB_EXIT2)
{
    if (scrTransitionDone())
        scrSwitchState(STATE_MENU);
}
