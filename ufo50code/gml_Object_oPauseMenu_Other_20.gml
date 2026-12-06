SUB_INIT = 0;
SUB_INIT_MENU = 1;
SUB_NAV = 2;

if (substate == SUB_INIT)
{
    drawMenu = true;
    MILESTONES_PER_PAGE = 3;
    MILESTONES_PAGES = ceil(global.ACH_TOTAL / MILESTONES_PER_PAGE);
    milestonesPage = 0;
    milestonesAchieved = 0;
    
    for (var i = 0; i < global.ACH_TOTAL; i++)
    {
        if (global.ach[i] > 0)
            milestonesAchieved++;
    }
    
    scrSwitchSub(SUB_INIT_MENU);
}
else if (substate == SUB_INIT_MENU)
{
    scrMenuCreate(scrString("menu_head_milestones"), 0);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
    
    for (var i = 0; i < MILESTONES_PAGES; i++)
    {
        pageArray[i] = string(i + 1) + "/" + string(MILESTONES_PAGES);
        
        if ((i + 1) < 10 && MILESTONES_PAGES >= 10)
            pageArray[i] = "0" + pageArray[i];
    }
    
    OP_PAGE = scrMenuItem(TYPE_DUAL_CENTER, scrString("menu_item_page"), 0, pageArray);
    OP_BACK = scrMenuItem(TYPE_SINGLE, scrString("menu_item_back_to_root"));
    menuSel = OP_PAGE;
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
            case OP_PAGE:
                scrSfxLibrary(soundToggle[currentSoundSet]);
                milestonesPage = choice;
                break;
            
            case OP_BACK:
                scrSfxLibrary(soundSubExit[currentSoundSet]);
                scrSwitchState(statePrev);
                break;
        }
    }
}
