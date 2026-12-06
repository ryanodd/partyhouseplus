SUB_INIT = 0;
SUB_NAV = 1;
var profileOpen = false;

if (global.currFile >= 1 && global.currFile <= global.NUM_PROFILES)
    profileOpen = true;

if (substate == SUB_INIT)
{
    if (!pauseSoundTrig)
    {
        scrSfxLibrary(soundSubEnter[currentSoundSet]);
        pauseSoundTrig = true;
    }
    
    drawMenu = true;
    scrMenuCreate(scrString("menu_head_root"), 0);
    
    if (profileOpen)
    {
        if (!global.arcadeCabinetMode || global.arcadeCabinetConfig)
        {
            OP_OPTIONS = scrMenuItem(TYPE_SINGLE, scrString("menu_item_options"));
            OP_PROSET = scrMenuItem(TYPE_SINGLE, scrString("menu_item_profile_settings"));
        }
        else
        {
            OP_OPTIONS = -1;
            OP_PROSET = -1;
            scrMenuSpacer(MENU_BIG_SPACER);
            scrMenuSpacer(MENU_BIG_SPACER);
        }
        
        OP_TERMINAL = scrMenuItem(TYPE_SINGLE, scrString("menu_item_ufo_terminal"));
        scrMenuSpacer(MENU_BIG_SPACER);
        OP_LIBRARY = scrMenuItem(TYPE_SINGLE, scrString("menu_item_back_to_library"));
        
        if (!global.arcadeCabinetMode)
        {
            OP_PROFILE = scrMenuItem(TYPE_SINGLE, scrString("menu_item_switch_profile"));
        }
        else
        {
            OP_PROFILE = -1;
            scrMenuSpacer(MENU_BIG_SPACER);
        }
        
        OP_QUIT = scrMenuItem(TYPE_SINGLE_CONFIRM, scrString("menu_item_quit"), scrString("menu_item_quit_confirm"));
        OP_LANGUAGE = -1;
        OP_MILESTONES = -1;
    }
    else
    {
        OP_OPTIONS = scrMenuItem(TYPE_SINGLE, scrString("menu_item_options"));
        OP_MILESTONES = scrMenuItem(TYPE_SINGLE, scrString("menu_item_view_milestones"));
        OP_LANGUAGE = scrMenuItem(TYPE_SINGLE, scrString("menu_item_change_language"));
        scrMenuSpacer(MENU_BIG_SPACER);
        scrMenuSpacer(MENU_BIG_SPACER);
        OP_LIBRARY = scrMenuItem(TYPE_SINGLE, scrString("menu_item_resume"));
        OP_QUIT = scrMenuItem(TYPE_SINGLE_CONFIRM, scrString("menu_item_quit"), scrString("menu_item_quit_confirm"));
        OP_PROSET = -1;
        OP_PROFILE = -1;
        OP_TERMINAL = -1;
    }
    
    menuSel = OP_LIBRARY;
    
    if (statePrev == STATE_TERMINAL)
        menuSel = OP_TERMINAL;
    
    if (statePrev == STATE_PROFILESET)
        menuSel = OP_PROSET;
    
    if (statePrev == STATE_LANGUAGE)
        menuSel = OP_LANGUAGE;
    
    if (statePrev == STATE_MILESTONES)
        menuSel = OP_MILESTONES;
    
    if (statePrev == STATE_OPTIONS)
        menuSel = OP_OPTIONS;
    
    scrSwitchSub(SUB_NAV);
}
else if (substate == SUB_NAV)
{
    var choice = scrMenuNavigation();
    
    if (choice == -2)
    {
        scrSfxLibrary(soundSubExit[currentSoundSet]);
        scrSwitchState(STATE_UNPAUSE);
        exit;
    }
    
    if (pressStart)
    {
        scrSfxLibrary(soundSubExit[currentSoundSet]);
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
            
            case OP_LANGUAGE:
                scrSfxLibrary(soundSubEnter[currentSoundSet]);
                scrSwitchState(STATE_LANGUAGE);
                break;
            
            case OP_PROSET:
                scrSfxLibrary(soundSubEnter[currentSoundSet]);
                scrSwitchState(STATE_PROFILESET);
                break;
            
            case OP_MILESTONES:
                scrSfxLibrary(soundSubEnter[currentSoundSet]);
                scrSwitchState(STATE_MILESTONES);
                break;
            
            case OP_TERMINAL:
                scrSfxLibrary(sfx__libTerminal00a);
                scrSwitchState(STATE_TERMINAL);
                break;
            
            case OP_LIBRARY:
                scrSfxLibrary(soundSubExit[currentSoundSet]);
                scrSwitchState(STATE_UNPAUSE);
                break;
            
            case OP_PROFILE:
                scrUnpause();
                scrCloseProfile();
                
                with (oLibrary)
                {
                    scrSfxLibrary(soundTitleConfirm);
                    scrSwitchState(STATE_PROFILE);
                    event_perform(ev_step, ev_step_begin);
                }
                
                break;
            
            case OP_QUIT:
                game_end();
                break;
        }
    }
}
