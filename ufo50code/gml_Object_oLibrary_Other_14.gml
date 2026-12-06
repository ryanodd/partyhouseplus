SUB_INIT = 0;
SUB_CLEANUP = 1;
SUB_LOAD = 2;
SUB_DELETE = 3;
SUB_DELETING = 4;
SUB_DELETE_FX = 5;
SUB_CONFIRM_DELETE = 6;
SUB_COPY_FROM = 7;
SUB_COPY_TO = 8;
SUB_COPYING = 9;
SUB_CONFIRM_OVERWRITE = 10;
SUB_COPY_FX = 11;

if (substate != SUB_INIT)
    parallaxCounter += PARALLAX_SPEED;

if (substate == SUB_INIT)
{
    if (statePrev == STATE_GAMES)
        parallaxCounter = 0;
    
    scrCloseProfile();
    
    with (oIcon)
        instance_destroy();
    
    global.drawLibraryBG = false;
    
    if (false && global.PROFILE_PRELOAD)
    {
        scrLoadProfile(global.PROFILE_PRELOAD);
        scrSwitchState(STATE_GAMES);
        exit;
    }
    
    for (var i = 1; i <= global.NUM_PROFILES_ACCESSIBLE; i++)
    {
        scrOpenFileManual(i);
        profileName[i] = scrReadString("profileName", scrStringVal("prof_name_default", i));
        timePlayed[i] = scrReadReal("timeSum", 0);
        
        if (timePlayed[i] > 0)
            fileExists[i] = true;
        else
            fileExists[i] = false;
        
        libBG[i] = scrReadReal("libraryBG", 0);
        goldWins[i] = 0;
        cherryWins[i] = 0;
        gardenWins[i] = 0;
        var winStatus = 0;
        
        for (var j = 1; j <= global.NUM_GAMES; j++)
        {
            winStatus = scrReadReal("gameWin" + string(global.mGameID[j]), 0);
            
            if (winStatus >= global.GOLD_WIN)
                goldWins[i]++;
            
            if (winStatus == global.CHERRY_WIN)
                cherryWins[i]++;
            
            winStatus = scrReadReal("gardenWin" + string(global.mGameID[j]), 0);
            
            if (winStatus > 0)
                gardenWins[i]++;
        }
        
        scrCloseCurrFile();
    }
    
    menuSel = profileSelFinal;
    menuSelOrig = 0;
    
    if (subPrev == SUB_COPYING)
        scrSwitchSub(SUB_COPY_FX);
    
    if (subPrev == SUB_DELETING)
        scrSwitchSub(SUB_DELETE_FX);
    else
        scrSwitchSub(SUB_CLEANUP);
}
else if (substate == SUB_CLEANUP)
{
    if (stateCounter++ >= 2)
    {
        scrPetCleanup();
        scrSwitchSub(SUB_LOAD);
    }
}
else if (substate == SUB_LOAD)
{
    menuSelBot = global.NUM_PROFILES_ACCESSIBLE + 1;
    var _startSel = menuSel;
    menuSel = scrVertNav(menuSel, menuSelBot);
    
    if (menuSel != _startSel)
        scrSfxLibrary(soundProfileNavi);
    
    if (fire2pressed)
    {
        if (menuSel < global.NUM_PROFILES_ACCESSIBLE)
        {
            scrSfxLibrary(soundProfileLoad);
            
            if (scrLoadProfile(menuSel + 1))
            {
                global.goldWins = goldWins[menuSel + 1];
                global.cherryWins = cherryWins[menuSel + 1];
                global.gardenWins = gardenWins[menuSel + 1];
                profileSelFinal = 0;
                
                if (global.goldWins == 50 && global.goldTimeAll == 0)
                {
                    scrOpenCurrFile();
                    global.goldTimeAll = scrReadReal("goldTime50", 0);
                    scrWriteReal("goldTimeAll", global.goldTimeAll);
                    scrCloseCurrFile();
                }
                
                if (global.cherryWins == 50 && global.cherryTimeAll == 0)
                {
                    scrOpenCurrFile();
                    global.cherryTimeAll = scrReadReal("cherryTime50", 0);
                    scrWriteReal("cherryTimeAll", global.cherryTimeAll);
                    scrCloseCurrFile();
                }
                
                scrSwitchState(STATE_GAMES);
            }
        }
        else if (menuSel == global.NUM_PROFILES_ACCESSIBLE)
        {
            scrSfxLibrary(soundProfileEditArm);
            scrSwitchSub(SUB_COPY_FROM);
            menuSel = 0;
        }
        else if (menuSel == (global.NUM_PROFILES_ACCESSIBLE + 1))
        {
            scrSfxLibrary(soundProfileEditArm);
            scrSwitchSub(SUB_DELETE);
            menuSel = 0;
        }
    }
    else if (fire1pressed)
    {
        scrSfxLibrary(soundProfileCancel);
        profileSelFinal = 0;
        scrSwitchState(STATE_LOGO);
    }
}
else if (substate == SUB_DELETE)
{
    menuSelBot = global.NUM_PROFILES_ACCESSIBLE;
    var _startSel = menuSel;
    menuSel = scrVertNav(menuSel, menuSelBot);
    
    if (menuSel != _startSel)
        scrSfxLibrary(soundProfileNavi);
    
    if (fire2pressed)
    {
        if (menuSel < global.NUM_PROFILES_ACCESSIBLE)
        {
            scrSfxLibrary(soundProfileWarn);
            menuSelOrig = menuSel;
            scrSwitchSub(SUB_CONFIRM_DELETE);
            stateCounter = 1;
        }
        else
        {
            scrSfxLibrary(soundProfileCancel);
            scrSwitchSub(SUB_LOAD);
            menuSel = global.NUM_PROFILES_ACCESSIBLE + 1;
        }
    }
    else if (fire1pressed)
    {
        scrSfxLibrary(soundProfileCancel);
        scrSwitchSub(SUB_LOAD);
        menuSel = 0;
    }
}
else if (substate == SUB_CONFIRM_DELETE)
{
    if (pressUp || pressDown)
    {
        scrSfxLibrary(soundProfileNavi);
        
        if (stateCounter == 0)
            stateCounter = 1;
        else
            stateCounter = 0;
    }
    
    if (fire2pressed && stateCounter == 0)
    {
        scrSfxLibrary(soundProfileDeleteConfirm);
        scrSwitchSub(SUB_DELETING);
    }
    else if (fire2pressed && stateCounter == 1)
    {
        scrSfxLibrary(soundProfileCancel);
        scrSwitchSub(SUB_LOAD);
        menuSel = global.NUM_PROFILES_ACCESSIBLE + 1;
    }
    else if (fire1pressed)
    {
        scrSfxLibrary(soundProfileCancel);
        scrSwitchSub(SUB_LOAD);
        menuSel = global.NUM_PROFILES_ACCESSIBLE + 1;
    }
}
else if (substate == SUB_DELETING)
{
    var filename = string_replace(global.SAVE_FILE, "*", string(menuSel + 1));
    
    if (file_exists(filename))
        file_delete(filename);
    
    for (var i = 0; i < 22; i++)
    {
        if ((i % 3) == 1)
        {
            var _explosion = instance_create_depth((80 + (16 * i)) - ((i div 3) * 16), 40 + (menuSel * 40) + (24 * (i % 3)), 0, oFX_Delay);
            
            with (_explosion)
            {
                depth = -10000;
                alarm[0] = max((i * 0.8) + 3 + scrIRandomRange(-2, 2), 1);
                createAni = 0.2;
            }
        }
    }
    
    deleteTarget = menuSel;
    scrSwitchSub(SUB_DELETE_FX);
}
else if (substate == SUB_DELETE_FX)
{
    if (stateCounter++ >= 32)
    {
        statePrev = STATE_LOGO;
        profileSelFinal = deleteTarget;
        scrSwitchSub(SUB_INIT);
    }
}
else if (substate == SUB_COPY_FROM)
{
    menuSelBot = global.NUM_PROFILES_ACCESSIBLE;
    var _startSel = menuSel;
    menuSel = scrVertNav(menuSel, menuSelBot);
    
    if (menuSel != _startSel)
        scrSfxLibrary(soundProfileNavi);
    
    if (fire2pressed)
    {
        if (menuSel < global.NUM_PROFILES_ACCESSIBLE)
        {
            scrSfxLibrary(soundProfileArm);
            copyFrom = menuSel;
            menuSel = 0;
            
            if (copyFrom == 0)
                menuSel = 1;
            
            scrSwitchSub(SUB_COPY_TO);
        }
        else
        {
            scrSfxLibrary(soundProfileCancel);
            scrSwitchSub(SUB_LOAD);
            menuSel = global.NUM_PROFILES_ACCESSIBLE;
        }
    }
    else if (fire1pressed)
    {
        scrSfxLibrary(soundProfileCancel);
        scrSwitchSub(SUB_LOAD);
        menuSel = global.NUM_PROFILES_ACCESSIBLE;
    }
}
else if (substate == SUB_COPY_TO)
{
    menuSelBot = global.NUM_PROFILES_ACCESSIBLE;
    var _startSel = menuSel;
    
    do
        menuSel = scrVertNav(menuSel, menuSelBot);
    until (menuSel != copyFrom);
    
    if (menuSel != _startSel)
        scrSfxLibrary(soundProfileNavi);
    
    if (fire2pressed)
    {
        if (menuSel < global.NUM_PROFILES_ACCESSIBLE)
        {
            copyTo = menuSel;
            
            if (fileExists[menuSel + 1])
            {
                scrSfxLibrary(soundProfileWarn);
                scrSwitchSub(SUB_CONFIRM_OVERWRITE);
                stateCounter = 1;
            }
            else
            {
                scrSfxLibrary(soundProfileCopyConfirm);
                scrSwitchSub(SUB_COPYING);
            }
        }
        else
        {
            scrSfxLibrary(soundProfileCancel);
            scrSwitchSub(SUB_LOAD);
            menuSel = global.NUM_PROFILES_ACCESSIBLE;
        }
    }
    else if (fire1pressed)
    {
        scrSfxLibrary(soundProfileCancel);
        scrSwitchSub(SUB_LOAD);
        menuSel = global.NUM_PROFILES_ACCESSIBLE;
    }
}
else if (substate == SUB_CONFIRM_OVERWRITE)
{
    if (pressUp || pressDown)
    {
        scrSfxLibrary(soundProfileNavi);
        
        if (stateCounter == 0)
            stateCounter = 1;
        else
            stateCounter = 0;
    }
    
    if (fire2pressed && stateCounter == 0)
    {
        scrSfxLibrary(soundProfileCopyConfirm);
        scrSwitchSub(SUB_COPYING);
    }
    else if (fire2pressed && stateCounter == 1)
    {
        scrSfxLibrary(soundProfileCancel);
        scrSwitchSub(SUB_LOAD);
        menuSel = global.NUM_PROFILES_ACCESSIBLE;
    }
    else if (fire1pressed)
    {
        scrSfxLibrary(soundProfileCancel);
        scrSwitchSub(SUB_LOAD);
        menuSel = global.NUM_PROFILES_ACCESSIBLE;
    }
}
else if (substate == SUB_COPYING)
{
    var fileFrom = string_replace(global.SAVE_FILE, "*", string(copyFrom + 1));
    var fileTo = string_replace(global.SAVE_FILE, "*", string(menuSel + 1));
    
    if (file_exists(fileTo))
        file_delete(fileTo);
    
    if (file_exists(fileFrom))
        file_copy(fileFrom, fileTo);
    
    scrOpenFileManual(copyTo + 1);
    var nameOfCopy = string_copy(profileName[copyFrom + 1], 1, global.MAX_PROFILE_NAME_LENGTH - 4);
    nameOfCopy += " CPY";
    scrWriteString("profileName", nameOfCopy);
    scrCloseCurrFile();
    statePrev = STATE_LOGO;
    profileSelFinal = copyTo;
    scrSwitchSub(SUB_INIT);
}
else if (substate == SUB_COPY_FX)
{
    if (stateCounter++ >= 56)
    {
        scrSwitchSub(SUB_LOAD);
        menuSel = 0;
    }
}
