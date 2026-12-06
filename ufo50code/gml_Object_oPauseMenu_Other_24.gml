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
    gamepadConnect[0] = true;
    gamepadConnect[1] = true;
    drawMenu = true;
    scrMenuCreate(scrString("menu_head_button_layout"), menuSel);
    OP_PLAYER = scrMenuItem(TYPE_PLAYER, scrString("menu_item_player"), currPlayer);
    
    if (gamepadConnect[currPlayer])
    {
        OP_SWAP = scrMenuItem(TYPE_DUAL, scrString("menu_item_layout"), global.invertedButtons[currPlayer], scrString("menu_op_standard"), scrString("menu_op_inverted"));
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        OP_FIRE1 = scrMenuItem(TYPE_DUAL_JOY, "  " + scrStringVal("menu_item_fire1", "{1}"), 0, global.joyMap[currPlayer][4]);
        itemSelectable[OP_FIRE1] = false;
        OP_FIRE2 = scrMenuItem(TYPE_DUAL_JOY, "  " + scrStringVal("menu_item_fire2", "{2}"), 0, global.joyMap[currPlayer][5]);
        itemSelectable[OP_FIRE2] = false;
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        scrMenuSpacer(MENU_MEDIUM_SPACER);
    }
    else
    {
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        scrMenuSpacer(MENU_MEDIUM_SPACER);
        OP_CONTROLLER = -1;
        OP_SWAP = -1;
        OP_FIRE1 = -1;
        OP_FIRE2 = -1;
    }
    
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
    
    if (choice >= 0)
    {
        switch (menuSel)
        {
            case OP_PLAYER:
                scrSfxLibrary(soundToggle[currentSoundSet]);
                currPlayer = choice;
                scrSwitchSub(SUB_INIT);
                break;
            
            case OP_SWAP:
                scrSfxLibrary(soundToggle[currentSoundSet]);
                global.doubledUpButtons[currPlayer] = true;
                global.invertedButtons[currPlayer] = !global.invertedButtons[currPlayer];
                
                if (!global.invertedButtons[currPlayer])
                {
                    global.joyMap[currPlayer][4] = 32771;
                    global.altFire1[currPlayer] = 32770;
                    global.joyMap[currPlayer][5] = 32769;
                    global.altFire2[currPlayer] = 32772;
                }
                else
                {
                    global.joyMap[currPlayer][4] = 32769;
                    global.altFire1[currPlayer] = 32772;
                    global.joyMap[currPlayer][5] = 32770;
                    global.altFire2[currPlayer] = 32771;
                }
                
                break;
            
            case OP_BACK:
                scrSfxLibrary(soundSubExit[currentSoundSet]);
                scrSwitchState(statePrev);
                break;
        }
    }
}
