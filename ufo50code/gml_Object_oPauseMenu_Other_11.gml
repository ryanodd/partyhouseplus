SUB_INIT = 0;
SUB_NAV = 1;

if (substate == SUB_INIT)
{
    if (!pauseSoundTrig)
    {
        scrSfxLibrary(soundPause[currentSoundSet]);
        pauseSoundTrig = true;
    }
    
    drawMenu = true;
    scrMenuCreate(scrString("menu_head_root"), 0);
    
    if (!global.arcadeCabinetMode || global.arcadeCabinetConfig)
    {
        OP_OPTIONS = scrMenuItem(TYPE_SINGLE, scrString("menu_item_options"));
        OP_GAMEINFO = scrMenuItem(TYPE_SINGLE, scrString("menu_head_game_info"));
        OP_PROSET = -1;
    }
    else
    {
        OP_OPTIONS = -1;
        OP_GAMEINFO = -1;
        OP_PROSET = -1;
        scrMenuSpacer(MENU_BIG_SPACER);
        scrMenuSpacer(MENU_BIG_SPACER);
    }
    
    OP_TERMINAL = scrMenuItem(TYPE_SINGLE, scrString("menu_item_ufo_terminal"));
    scrMenuSpacer(MENU_BIG_SPACER);
    OP_RESUME = scrMenuItem(TYPE_SINGLE, scrString("menu_item_resume_game"));
    OP_RESET = scrMenuItem(TYPE_SINGLE_CONFIRM, scrString("menu_item_reset"), scrString("menu_item_reset_confirm"));
    OP_LIBRARY = scrMenuItem(TYPE_SINGLE_CONFIRM, scrString("menu_item_back_to_library"), scrString("menu_item_back_to_library_confirm"));
    menuSel = OP_RESUME;
    
    if (statePrev == STATE_TERMINAL)
        menuSel = OP_TERMINAL;
    
    if (statePrev == STATE_GAMEINFO)
        menuSel = OP_GAMEINFO;
    
    if (statePrev == STATE_PROFILESET)
        menuSel = OP_PROSET;
    
    if (statePrev == STATE_OPTIONS)
        menuSel = OP_OPTIONS;
    
    scrSwitchSub(SUB_NAV);
}
else if (substate == SUB_NAV)
{
    var choice = scrMenuNavigation();
    
    if (choice == -2)
    {
        scrSwitchState(STATE_UNPAUSE);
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
            case OP_OPTIONS:
                scrSfxLibrary(soundSubEnter[currentSoundSet]);
                scrSwitchState(STATE_OPTIONS);
                break;
            
            case OP_GAMEINFO:
                scrSfxLibrary(soundSubEnter[currentSoundSet]);
                scrSwitchState(STATE_GAMEINFO);
                break;
            
            case OP_PROSET:
                scrSfxLibrary(soundSubEnter[currentSoundSet]);
                scrSwitchState(STATE_PROFILESET);
                break;
            
            case OP_TERMINAL:
                scrSfxLibrary(sfx__libTerminal00a);
                scrSwitchState(STATE_TERMINAL);
                break;
            
            case OP_RESUME:
                scrSwitchState(STATE_UNPAUSE);
                break;
            
            case OP_RESET:
                global.resetGame = true;
                scrExitToTitleScreen();
                break;
            
            case OP_LIBRARY:
                scrExitToLibrary();
                scrClearCheats();
                break;
        }
    }
}
