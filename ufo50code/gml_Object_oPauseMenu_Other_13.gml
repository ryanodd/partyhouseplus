SUB_PRE_INIT = 0;
SUB_INIT = 1;
SUB_NAV = 2;
SUB_GET_JOY = 3;
SUB_RESET = 4;
SUB_GET_SLOT = 5;
global.needToSaveConfig = true;

if (substate == SUB_PRE_INIT)
{
    currPlayer = 0;
    
    for (var p = 0; p <= 1; p++)
    {
        for (var i = 0; i < 7; i++)
            joyMap[p][i] = global.joyMap[p][i];
    }
    
    menuSel = 0;
    resetCounter = 0;
    scrSwitchSub(SUB_INIT);
}
else if (substate == SUB_INIT)
{
    slotList = array_create(0);
    var n = 0;
    var gp_num = gamepad_get_device_count();
    
    for (var i = 0; i < gp_num; i++)
    {
        if (gamepad_is_connected(i))
        {
            slotList[n] = i;
            n++;
        }
    }
    
    padCount = array_length(slotList);
    gamepadConnect[0] = gamepad_is_connected(global.joySlot[0]);
    gamepadConnect[1] = gamepad_is_connected(global.joySlot[1]);
    drawMenu = true;
    scrMenuCreate(scrString("menu_head_joypad_config"), menuSel);
    OP_PLAYER = scrMenuItem(TYPE_PLAYER, scrString("menu_item_player"), currPlayer);
    
    if (gamepadConnect[currPlayer])
    {
        OP_SLOT = scrMenuItem(TYPE_DUAL_DETECT, scrString("menu_item_joypad_pairing"), 0, scrStringVal("menu_op_pad_num", global.joySlot[currPlayer]));
        OP_CONTROLLER = scrMenuItem(TYPE_DUAL, scrString("menu_item_controller_type"), global.joyType[currPlayer], global.JOY_TYPE_NAME);
        OP_UP = scrMenuItem(TYPE_DUAL_JOY, scrString("menu_item_up"), 0, joyMap[currPlayer][0]);
        OP_DOWN = scrMenuItem(TYPE_DUAL_JOY, scrString("menu_item_down"), 0, joyMap[currPlayer][1]);
        OP_LEFT = scrMenuItem(TYPE_DUAL_JOY, scrString("menu_item_left"), 0, joyMap[currPlayer][2]);
        OP_RIGHT = scrMenuItem(TYPE_DUAL_JOY, scrString("menu_item_right"), 0, joyMap[currPlayer][3]);
        OP_FIRE1 = scrMenuItem(TYPE_DUAL_JOY, scrStringVal("menu_item_fire1", "{1}"), 0, joyMap[currPlayer][4]);
        OP_FIRE2 = scrMenuItem(TYPE_DUAL_JOY, scrStringVal("menu_item_fire2", "{2}"), 0, joyMap[currPlayer][5]);
        OP_START = scrMenuItem(TYPE_DUAL_JOY, scrString("menu_item_start"), 0, joyMap[currPlayer][6]);
    }
    else
    {
        OP_SLOT = scrMenuItem(TYPE_DUAL_DETECT, scrString("menu_item_joypad_pairing"), 0, "NONE");
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        OP_CONTROLLER = -1;
        OP_UP = -1;
        OP_DOWN = -1;
        OP_LEFT = -1;
        OP_RIGHT = -1;
        OP_FIRE1 = -1;
        OP_FIRE2 = -1;
        OP_START = -1;
    }
    
    OP_BACK = scrMenuItem(TYPE_SINGLE, scrString("menu_item_back_to_settings"));
    scrSwitchSub(SUB_NAV);
}
else if (substate == SUB_NAV)
{
    if (scrGetJoyCount() != padCount)
    {
        scrFixJoyDisconnect();
        player = 2;
        joySlot = global.joySlot[0];
        scrSwitchSub(SUB_INIT);
        exit;
    }
    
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
    
    if (gamepad_button_check(joySlot, gp_shoulderl) && gamepad_button_check(joySlot, gp_shoulderr))
        resetCounter++;
    else
        resetCounter = 0;
    
    if (resetCounter >= 120)
    {
        resetCounter = 0;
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
            
            case OP_SLOT:
                scrSfxLibrary(soundPrime[currentSoundSet]);
                strInput = scrStringVal("menu_misc_joy_assign", currPlayer + 1);
                scrSwitchSub(SUB_GET_SLOT);
                break;
            
            case OP_CONTROLLER:
                scrSfxLibrary(soundToggle[currentSoundSet]);
                global.joyType[currPlayer] = choice;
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
                scrSwitchSub(SUB_GET_JOY);
                break;
            
            case OP_BACK:
                scrSfxLibrary(soundSubExit[currentSoundSet]);
                scrSwitchState(statePrev);
                break;
        }
    }
}
else if (substate == SUB_GET_JOY)
{
    if (stateCounter == 0)
    {
        if (keyboard_check_released(global.keyMap[0][5]) || keyboard_check_released(global.keyMap[1][5]) || gamepad_button_check_released(global.joySlot[0], global.joyMap[0][5]) || gamepad_button_check_released(global.joySlot[1], global.joyMap[1][5]) || keyboard_check_released(vk_enter))
            stateCounter = 1;
    }
    else if (stateCounter == 1)
    {
        if (keyboard_check_pressed(vk_anykey))
        {
            scrSwitchSub(SUB_NAV);
            exit;
        }
        
        if (scrJoyCheck(!currPlayer) != -1)
        {
            scrSwitchSub(SUB_NAV);
            exit;
        }
        
        currJoy = scrJoyCheck(currPlayer);
        
        if (currJoy != -1)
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
            
            var _isValid = true;
            
            if (scrGetJoyIndex(currJoy) >= array_length(global.JOY_ASSIGNABLE))
                _isValid = false;
            else if (!global.JOY_ASSIGNABLE[scrGetJoyIndex(currJoy)])
                _isValid = false;
            
            if (_isValid)
            {
                scrSfxLibrary(soundSet[currentSoundSet]);
                
                for (var i = 0; i < 7; i++)
                {
                    if (i != currInput)
                    {
                        if (currJoy == joyMap[currPlayer][i])
                            joyMap[currPlayer][i] = joyMap[currPlayer][currInput];
                    }
                }
                
                joyMap[currPlayer][currInput] = currJoy;
                
                for (var p = 0; p <= 1; p++)
                {
                    for (var i = 0; i < 7; i++)
                        global.joyMap[p][i] = joyMap[p][i];
                }
                
                global.doubledUpButtons[currPlayer] = false;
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
                joyMap[p][i] = global.DEFAULT_JOY[p][i];
        }
        
        for (var p = 0; p <= 1; p++)
        {
            for (var i = 0; i < 7; i++)
                global.joyMap[p][i] = joyMap[p][i];
        }
        
        global.doubledUpButtons[0] = true;
        global.doubledUpButtons[1] = true;
        global.joyType[0] = scrDetectJoyType(0);
        global.joyType[1] = scrDetectJoyType(1);
        stateCounter = 1;
    }
    
    if (stateCounter == 1)
    {
        var _okay = scrGetOkay("menu_misc_defaults_restored");
        
        if (_okay == true)
            scrSwitchSub(SUB_INIT);
    }
}
else if (substate == SUB_GET_SLOT)
{
    if (stateCounter == 0)
    {
        if (keyboard_check_released(global.keyMap[0][5]) || keyboard_check_released(global.keyMap[1][5]) || gamepad_button_check_released(global.joySlot[0], global.joyMap[0][5]) || gamepad_button_check_released(global.joySlot[1], global.joyMap[1][5]) || keyboard_check_released(vk_enter))
            stateCounter = 1;
    }
    else if (stateCounter == 1)
    {
        if (keyboard_check_pressed(vk_anykey))
        {
            global.joySlot[currPlayer] = -1;
            scrSwitchSub(SUB_INIT);
            exit;
        }
        
        var _slotChosen = -1;
        
        for (var i = 0; i < array_length(slotList); i++)
        {
            var _slot = slotList[i];
            
            if (gamepad_button_check_pressed(_slot, gp_face1))
                _slotChosen = _slot;
            
            if (gamepad_button_check_pressed(_slot, gp_face2))
                _slotChosen = _slot;
            
            if (gamepad_button_check_pressed(_slot, gp_face3))
                _slotChosen = _slot;
            
            if (gamepad_button_check_pressed(_slot, gp_face4))
                _slotChosen = _slot;
            
            if (gamepad_button_check_pressed(_slot, gp_shoulderl))
                _slotChosen = _slot;
            
            if (gamepad_button_check_pressed(_slot, gp_shoulderlb))
                _slotChosen = _slot;
            
            if (gamepad_button_check_pressed(_slot, gp_shoulderr))
                _slotChosen = _slot;
            
            if (gamepad_button_check_pressed(_slot, gp_shoulderrb))
                _slotChosen = _slot;
            
            if (gamepad_button_check_pressed(_slot, gp_padu))
                _slotChosen = _slot;
            
            if (gamepad_button_check_pressed(_slot, gp_padd))
                _slotChosen = _slot;
            
            if (gamepad_button_check_pressed(_slot, gp_padl))
                _slotChosen = _slot;
            
            if (gamepad_button_check_pressed(_slot, gp_padr))
                _slotChosen = _slot;
        }
        
        if (_slotChosen != -1)
        {
            scrSfxLibrary(soundSet[currentSoundSet]);
            var _oldSlot = global.joySlot[currPlayer];
            global.joySlot[currPlayer] = _slotChosen;
            
            if (_slotChosen == global.joySlot[!currPlayer])
                global.joySlot[!currPlayer] = _oldSlot;
            
            if (player != 2)
            {
                player = 2;
                joySlot = global.joySlot[0];
            }
            
            stateCounter = 2;
        }
    }
    else if (stateCounter == 2)
    {
        scrSwitchSub(SUB_INIT);
    }
}
