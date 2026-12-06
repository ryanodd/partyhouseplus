SUB_INIT = 0;
SUB_NAV = 1;
SUB_RESET = 2;
SUB_CHANGE_LANG = 3;
global.needToSaveProfileSettings = true;

if (substate == SUB_INIT)
{
    drawMenu = true;
    scrMenuCreate(scrString("menu_head_profile_settings"), 0);
    OP_FILENAME = scrMenuItem(TYPE_DUAL, scrString("menu_item_profile_name"), 0, global.currFileName);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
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
    
    OP_LANGUAGE = scrMenuItem(TYPE_DUAL, scrString("menu_item_language"), global.profileLanguage, langNames);
    OP_BACKGROUND = scrMenuItem(TYPE_DUAL, scrString("menu_item_mood"), global.libraryBG, moodOptions);
    OP_SORTDEFAULT = scrMenuItem(TYPE_DUAL, scrString("menu_item_filter"), global.sortDefault, global.SORT_DISPLAY_NAME);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    OP_BACK = scrMenuItem(TYPE_SINGLE, scrString("menu_item_back_to_root"));
    
    if (subPrev == SUB_CHANGE_LANG)
        menuSel = 2;
    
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
            case OP_FILENAME:
                scrSfxLibrary(soundSubEnter[currentSoundSet]);
                scrSwitchState(STATE_NAME);
                break;
            
            case OP_LANGUAGE:
                scrSfxLibrary(soundToggle[currentSoundSet]);
                global.profileLanguage = langIDs[choice];
                scrSwitchSub(SUB_CHANGE_LANG);
                break;
            
            case OP_BACKGROUND:
                scrSfxLibrary(soundToggle[currentSoundSet]);
                global.libraryBG = choice;
                break;
            
            case OP_SORTDEFAULT:
                scrSfxLibrary(soundToggle[currentSoundSet]);
                global.sortDefault = choice;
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
else if (substate == SUB_RESET)
{
    if (stateCounter == 0)
    {
        global.profileLanguage = global.defaultLanguage;
        var _success = scrUpdateLanguage(global.profileLanguage);
        
        if (false && !_success)
            trace("Some text was not found!");
        
        global.libraryBG = 0;
        global.sortDefault = 0;
        global.currFileName = scrStringVal("prof_name_default", global.currFile);
        stateCounter++;
    }
    else if (stateCounter == 1)
    {
        var _okay = scrGetOkay("menu_misc_defaults_restored");
        
        if (_okay == true)
            scrSwitchSub(SUB_INIT);
    }
}
else if (substate == SUB_CHANGE_LANG)
{
    var _success = scrUpdateLanguage(global.profileLanguage);
    
    if (false && !_success)
        trace("Some text was not found!");
    
    if (global.cherryWins >= 50)
        numMoods = global.NUM_BGS;
    else if (global.goldWins >= 50)
        numMoods = global.NUM_BGS - 1;
    else
        numMoods = global.NUM_BGS - 2;
    
    for (var i = 0; i < numMoods; i++)
        moodOptions[i] = global.BG_DISPLAY_NAME[i];
    
    if (global.libraryBG >= numMoods)
        global.libraryBG = 0;
    
    scrSwitchSub(SUB_INIT);
}
