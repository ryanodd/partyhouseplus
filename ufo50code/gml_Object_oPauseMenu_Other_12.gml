SUB_PRE_INIT = 0;
SUB_INIT = 1;
SUB_NAV = 2;
SUB_GET_KEY = 3;
SUB_RESET = 4;
global.needToSaveConfig = true;

if (substate == SUB_PRE_INIT)
{
    currPlayer = 0;
    
    for (var p = 0; p <= 1; p++)
    {
        for (var i = 0; i < 7; i++)
            keyMap[p][i] = global.keyMap[p][i];
    }
    
    menuSel = 0;
    scrSwitchSub(SUB_INIT);
}
else if (substate == SUB_INIT)
{
    drawMenu = true;
    scrMenuCreate(scrString("menu_head_keyboard_config"), menuSel);
    OP_PLAYER = scrMenuItem(TYPE_PLAYER, scrString("menu_item_player"), currPlayer);
    OP_UP = scrMenuItem(TYPE_DUAL_KEY, scrString("menu_item_up"), 0, keyMap[currPlayer][0]);
    OP_DOWN = scrMenuItem(TYPE_DUAL_KEY, scrString("menu_item_down"), 0, keyMap[currPlayer][1]);
    OP_LEFT = scrMenuItem(TYPE_DUAL_KEY, scrString("menu_item_left"), 0, keyMap[currPlayer][2]);
    OP_RIGHT = scrMenuItem(TYPE_DUAL_KEY, scrString("menu_item_right"), 0, keyMap[currPlayer][3]);
    OP_FIRE1 = scrMenuItem(TYPE_DUAL_KEY, scrStringVal("menu_item_fire1", "{1}"), 0, keyMap[currPlayer][4]);
    OP_FIRE2 = scrMenuItem(TYPE_DUAL_KEY, scrStringVal("menu_item_fire2", "{2}"), 0, keyMap[currPlayer][5]);
    OP_START = scrMenuItem(TYPE_DUAL_KEY, scrString("menu_item_start"), 0, keyMap[currPlayer][6]);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    OP_BACK = scrMenuItem(TYPE_SINGLE, scrString("menu_item_back_to_settings"));
    scrSwitchSub(SUB_NAV);
}
else if (substate == SUB_NAV)
{
    var choice = scrMenuNavigation();
    
    if (choice == -2)
    {
        scrSfxLibrary(soundSubExit[currentSoundSet]);
        scrSwitchState(statePrev);
        exit;
    }
    
    if (pressStart)
    {
        scrSwitchState(STATE_UNPAUSE);
        exit;
    }
    
    if (keyboard_check_pressed(vk_f1))
    {
        scrSfxLibrary(soundSet[currentSoundSet]);
        scrSwitchSub(SUB_RESET);
        exit;
    }
    
    if (choice >= 0)
    {
        switch (menuSel)
        {
            case OP_PLAYER:
                scrSfxLibrary(soundToggle[currentSoundSet]);
                currPlayer = choice;
                scrSwitchSub(SUB_INIT);
                break;
            
            case OP_UP:
            case OP_DOWN:
            case OP_LEFT:
            case OP_RIGHT:
            case OP_FIRE1:
            case OP_FIRE2:
            case OP_START:
                scrSfxLibrary(soundPrime[currentSoundSet]);
                strInput = itemName[menuSel];
                scrSwitchSub(SUB_GET_KEY);
                break;
            
            case OP_BACK:
                scrSfxLibrary(soundSubExit[currentSoundSet]);
                scrSwitchState(statePrev);
                break;
        }
    }
}
else if (substate == SUB_GET_KEY)
{
    if (stateCounter == 0)
    {
        if (keyboard_check_released(global.keyMap[0][5]) || keyboard_check_released(global.keyMap[1][5]) || gamepad_button_check_released(global.joySlot[0], global.joyMap[0][5]) || gamepad_button_check_released(global.joySlot[1], global.joyMap[1][5]) || keyboard_check_released(vk_enter))
            stateCounter = 1;
    }
    else if (stateCounter == 1)
    {
        if (scrJoyCheck(0) != -1 || scrJoyCheck(1) != -1)
        {
            scrSwitchSub(SUB_NAV);
            exit;
        }
        
        if (keyboard_key != vk_nokey)
        {
            var currInput;
            
            if (menuSel == OP_UP)
                currInput = 0;
            
            if (menuSel == OP_DOWN)
                currInput = 1;
            
            if (menuSel == OP_LEFT)
                currInput = 2;
            
            if (menuSel == OP_RIGHT)
                currInput = 3;
            
            if (menuSel == OP_FIRE1)
                currInput = 4;
            
            if (menuSel == OP_FIRE2)
                currInput = 5;
            
            if (menuSel == OP_START)
                currInput = 6;
            
            var currKey = keyboard_key;
            var _isValid = true;
            
            if (currKey >= array_length(global.KEY_ASSIGNABLE))
                _isValid = false;
            else if (!global.KEY_ASSIGNABLE[currKey])
                _isValid = false;
            
            if (_isValid)
            {
                scrSfxLibrary(soundSet[currentSoundSet]);
                
                for (var p = 0; p <= 1; p++)
                {
                    for (var i = 0; i < 7; i++)
                    {
                        if (p != currPlayer || i != currInput)
                        {
                            if (currKey == keyMap[p][i])
                                keyMap[p][i] = keyMap[currPlayer][currInput];
                        }
                    }
                }
                
                keyMap[currPlayer][currInput] = currKey;
                
                for (var p = 0; p <= 1; p++)
                {
                    for (var i = 0; i < 7; i++)
                        global.keyMap[p][i] = keyMap[p][i];
                }
                
                stateCounter = 2;
            }
            else
            {
                scrSwitchSub(SUB_NAV);
                exit;
            }
        }
    }
    else if (stateCounter == 2)
    {
        scrSwitchSub(SUB_INIT);
    }
}
else if (substate == SUB_RESET)
{
    if (stateCounter == 0)
    {
        for (var p = 0; p <= 1; p++)
        {
            for (var i = 0; i < 7; i++)
                keyMap[p][i] = global.DEFAULT_KEY[p][i];
        }
        
        for (var p = 0; p <= 1; p++)
        {
            for (var i = 0; i < 7; i++)
                global.keyMap[p][i] = keyMap[p][i];
        }
        
        stateCounter = 1;
    }
    
    if (stateCounter == 1)
    {
        var _okay = scrGetOkay("menu_misc_defaults_restored");
        
        if (_okay == true)
            scrSwitchSub(SUB_INIT);
    }
}
