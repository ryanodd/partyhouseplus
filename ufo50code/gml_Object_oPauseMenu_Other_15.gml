SUB_INIT = 0;
SUB_NAV = 1;
SUB_RESET = 2;
global.needToSaveConfig = true;

if (substate == SUB_INIT)
{
    drawMenu = true;
    scrMenuCreate(scrString("menu_head_audio_settings"), 0);
    OP_SOUND = scrMenuItem(TYPE_DUAL, scrString("menu_item_sound"), global.AUDIO_SFX_TOGGLE, scrString("menu_op_off"), scrString("menu_op_on"));
    OP_MUSIC = scrMenuItem(TYPE_DUAL, scrString("menu_item_music"), global.AUDIO_BGM_TOGGLE, scrString("menu_op_off"), scrString("menu_op_on"));
    OP_VOLUME = scrMenuItem(TYPE_METER, scrString("menu_item_volume"), global.AUDIO_VOLUME * 10, 0, 10);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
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
            case OP_SOUND:
                if (choice == true)
                    scrSfxLibrary(soundToggle[currentSoundSet]);
                
                global.AUDIO_SFX_TOGGLE = choice;
                scrSetGain();
                break;
            
            case OP_MUSIC:
                scrSfxLibrary(soundToggle[currentSoundSet]);
                global.AUDIO_BGM_TOGGLE = choice;
                scrSetGain();
                break;
            
            case OP_VOLUME:
                var _playSFX = true;
                choice = clamp(choice / 10, 0, 1);
                
                if (global.AUDIO_VOLUME == choice)
                    _playSFX = false;
                
                global.AUDIO_VOLUME = choice;
                scrSetGain();
                
                if (global.AUDIO_VOLUME == 0)
                    _playSFX = false;
                
                if (_playSFX)
                    scrSfxLibrary(soundValue[currentSoundSet]);
                
                break;
            
            case OP_BACK:
                scrSfxLibrary(soundSubExit[currentSoundSet]);
                scrSwitchState(statePrev);
                break;
        }
    }
}
else if (substate == SUB_RESET)
{
    if (stateCounter == 0)
    {
        global.AUDIO_BGM_TOGGLE = true;
        global.AUDIO_SFX_TOGGLE = true;
        global.AUDIO_VOLUME = global.DEFAULT_AUDIO_VOLUME;
        scrSetGain();
        stateCounter++;
    }
    else if (stateCounter == 1)
    {
        var _okay = scrGetOkay("menu_misc_defaults_restored");
        
        if (_okay == true)
            scrSwitchSub(SUB_INIT);
    }
}
