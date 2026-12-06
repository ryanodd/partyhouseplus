SUB_INIT = 0;
SUB_NAV = 1;

if (substate == SUB_INIT)
{
    drawMenu = true;
    scrMenuCreate(scrString("menu_head_options"), 0);
    OP_KEYCONFIG = scrMenuItem(TYPE_SINGLE, scrString("menu_item_keyboard_config"));
    OP_JOYCONFIG = scrMenuItem(TYPE_SINGLE, scrString("menu_item_joypad_config"));
    OP_VIDEO = scrMenuItem(TYPE_SINGLE, scrString("menu_item_video_settings"));
    OP_AUDIO = scrMenuItem(TYPE_SINGLE, scrString("menu_item_audio_settings"));
    scrMenuSpacer(MENU_BIG_SPACER);
    scrMenuSpacer(MENU_BIG_SPACER);
    OP_BACK = scrMenuItem(TYPE_SINGLE, scrString("menu_item_back_to_root"));
    OP_BUTTON_LAYOUT = -1;
    menuSel = 0;
    
    if (statePrev == STATE_KEYCONFIG)
        menuSel = OP_KEYCONFIG;
    
    if (statePrev == STATE_JOYCONFIG)
        menuSel = OP_JOYCONFIG;
    
    if (statePrev == STATE_VIDEO)
        menuSel = OP_VIDEO;
    
    if (statePrev == STATE_AUDIO)
        menuSel = OP_AUDIO;
    
    if (statePrev == STATE_BUTTON_LAYOUT)
        menuSel = OP_BUTTON_LAYOUT;
    
    scrSwitchSub(SUB_NAV);
}
else if (substate == SUB_NAV)
{
    var choice = scrMenuNavigation();
    
    if (choice == -2)
    {
        scrSfxLibrary(soundSubExit[currentSoundSet]);
        
        if (scrInGame())
            scrSwitchState(STATE_ROOT_GAME);
        else
            scrSwitchState(STATE_ROOT_LIBRARY);
        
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
            case OP_KEYCONFIG:
                scrSwitchState(STATE_KEYCONFIG);
                scrSfxLibrary(soundSubEnter[currentSoundSet]);
                break;
            
            case OP_JOYCONFIG:
                scrSwitchState(STATE_JOYCONFIG);
                scrSfxLibrary(soundSubEnter[currentSoundSet]);
                break;
            
            case OP_BUTTON_LAYOUT:
                scrSwitchState(STATE_BUTTON_LAYOUT);
                scrSfxLibrary(soundSubEnter[currentSoundSet]);
                break;
            
            case OP_VIDEO:
                scrSwitchState(STATE_VIDEO);
                scrSfxLibrary(soundSubEnter[currentSoundSet]);
                break;
            
            case OP_AUDIO:
                scrSwitchState(STATE_AUDIO);
                scrSfxLibrary(soundSubEnter[currentSoundSet]);
                break;
            
            case OP_BACK:
                scrSfxLibrary(soundSubExit[currentSoundSet]);
                
                if (scrInGame())
                    scrSwitchState(STATE_ROOT_GAME);
                else
                    scrSwitchState(STATE_ROOT_LIBRARY);
                
                break;
        }
    }
}
