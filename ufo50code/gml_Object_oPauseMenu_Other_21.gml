SUB_INIT = 0;
SUB_NAV = 1;
SUB_RESET = 2;
global.needToSaveConfig = true;

if (substate == SUB_INIT)
{
    drawMenu = true;
    scrMenuCreate(scrString("menu_head_language"), 0);
    langNames = array_create(0);
    langIDs = array_create(0);
    
    for (var i = 0; i < global.NUM_LANG; i++)
    {
        if (global.LANG_MENU_ON[i])
        {
            array_push(langNames, global.LANG_DISPLAY_NAME[i]);
            array_push(langIDs, i);
        }
    }
    
    OP_LANGUAGE = scrMenuItem(TYPE_DUAL, scrString("menu_item_language"), global.defaultLanguage, langNames);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    OP_BACK = scrMenuItem(TYPE_SINGLE, scrString("menu_item_back_to_root"));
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
            case OP_LANGUAGE:
                scrSfxLibrary(soundToggle[currentSoundSet]);
                global.defaultLanguage = langIDs[choice];
                var _success = scrUpdateLanguage(global.defaultLanguage);
                
                if (false && !_success)
                    trace("Some text was not found!");
                
                scrSwitchSub(SUB_INIT);
                break;
            
            case OP_BACK:
                scrSfxLibrary(soundSubExit[currentSoundSet]);
                scrSwitchState(statePrev);
                break;
        }
    }
}
