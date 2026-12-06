SUB_INIT = 0;
SUB_NAV = 1;
SUB_DELAY = 2;
SUB_RESET = 3;
global.needToSaveConfig = true;

if (substate == SUB_INIT)
{
    prevFullScreen = window_get_fullscreen();
    drawMenu = true;
    scrMenuCreate(scrString("menu_head_video_settings"), 0);
    delayLenShort = 8;
    delayLenLong = 22;
    delayCenterWindow = 20;
    delayLen = delayLenShort;
    var _dispIndex = 1;
    
    if (!global.dispBordered)
        _dispIndex = 2;
    else if (!window_get_fullscreen())
        _dispIndex = 0;
    
    OP_DISPLAY = scrMenuItem(TYPE_DUAL, scrString("menu_item_display"), _dispIndex, scrString("menu_op_windowed"), scrString("menu_op_fullscreen"), scrString("menu_op_borderless"));
    OP_SCALE = scrMenuItem(TYPE_DUAL_INT, scrString("menu_item_scale"), global.scale - 1, 1, (global.scaleFill <= global.scaleMax) ? global.scaleMax : (global.scaleMax + 1), scrString("menu_op_scale_fill"));
    OP_CRT = scrMenuItem(TYPE_DUAL, scrString("menu_item_crt"), global.scanlines, scrString("menu_op_off"), scrString("menu_op_crt_half"), scrString("menu_op_crt_full"));
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    OP_BACK = scrMenuItem(TYPE_SINGLE, scrString("menu_item_back_to_settings"));
    menuSel = OP_DISPLAY;
    scrSwitchSub(SUB_NAV);
}
else if (substate == SUB_NAV)
{
    var choice = scrMenuNavigation();
    
    if (prevFullScreen != window_get_fullscreen())
    {
        scrSwitchSub(SUB_INIT);
        exit;
    }
    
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
            case OP_DISPLAY:
                scrSfxLibrary(soundToggle[currentSoundSet]);
                
                if (choice == 0)
                {
                    global.dispBordered = true;
                    global.fullscreen = false;
                    window_set_showborder(global.dispBordered);
                    window_set_fullscreen(global.fullscreen);
                    
                    if (global.scale == global.scaleMax)
                    {
                        global.scale = global.scaleMax - 1;
                        itemIndex[OP_SCALE] = global.scale - 1;
                    }
                    
                    var _trueScale = min(global.scale, global.scaleFill);
                    window_set_size(384 * _trueScale, 216 * _trueScale);
                }
                else if (choice == 1)
                {
                    global.dispBordered = true;
                    global.fullscreen = true;
                    window_enable_borderless_fullscreen(!global.dispBordered);
                    window_set_fullscreen(global.fullscreen);
                    
                    if (global.scale != global.scaleMax)
                    {
                        global.scale = global.scaleMax;
                        itemIndex[OP_SCALE] = global.scale - 1;
                    }
                }
                else if (choice == 2)
                {
                    global.dispBordered = false;
                    global.fullscreen = true;
                    window_enable_borderless_fullscreen(!global.dispBordered);
                    window_set_fullscreen(global.fullscreen);
                    
                    if (global.scale != global.scaleMax)
                    {
                        global.scale = global.scaleMax;
                        itemIndex[OP_SCALE] = global.scale - 1;
                    }
                }
                
                prevFullScreen = window_get_fullscreen();
                delayLen = delayLenLong;
                scrSwitchSub(SUB_DELAY);
                break;
            
            case OP_SCALE:
                scrSfxLibrary(soundToggle[currentSoundSet]);
                global.scale = choice + 1;
                var _trueScale = min(global.scale, global.scaleFill);
                window_set_size(384 * _trueScale, 216 * _trueScale);
                delayLen = delayLenShort;
                scrSwitchSub(SUB_DELAY);
                break;
            
            case OP_CRT:
                scrSfxLibrary(soundToggle[currentSoundSet]);
                global.scanlines = choice;
                delayLen = delayLenShort;
                scrSwitchSub(SUB_DELAY);
                break;
            
            case OP_BACK:
                scrSfxLibrary(soundSubExit[currentSoundSet]);
                scrSwitchState(statePrev);
                break;
        }
    }
}
else if (substate == SUB_DELAY)
{
    stateCounter++;
    
    if (stateCounter == 1)
    {
        oldSel = menuSel;
        menuSel = -1;
    }
    
    if ((delayLen == delayLenShort && stateCounter == 2) || (delayLen == delayLenLong && stateCounter == delayCenterWindow))
    {
        if (!window_get_fullscreen())
            window_center();
    }
    
    if (stateCounter >= delayLen)
    {
        menuSel = oldSel;
        scrSwitchSub(SUB_NAV);
    }
}
else if (substate == SUB_RESET)
{
    if (stateCounter == 0)
    {
        scrSetDisplayDefaults(false);
        stateCounter++;
    }
    else if (stateCounter == 1)
    {
        if (!window_get_fullscreen())
            window_center();
        
        stateCounter++;
    }
    else if (stateCounter == 2)
    {
        var _okay = scrGetOkay("menu_misc_defaults_restored");
        
        if (_okay == true)
            scrSwitchSub(SUB_INIT);
    }
}
