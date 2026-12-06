SUB_INIT = 0;
SUB_DROPDOWN = 1;
SUB_SLIDERIGHT = 2;
SUB_TITLE = 3;
SUB_CONFIRM = 4;
SUB_SELECTED = 5;
SUB_BUFFER = 6;

if (substate == SUB_INIT)
{
    attractTimer = 0;
    introTimer = 0;
    specialState = 0;
    menuSel = 0;
    menuOption = false;
    
    for (var i = 0; i < 8; i++)
        menuToggle[i] = -1;
    
    for (var i = 0; i < 8; i++)
        menuAvail[i] = true;
    
    if (global.mGameTitleMusic[global.currGame] != -1)
    {
        if (global.mGameTitleMusicLoop[global.currGame])
            scrBGM(global.mGameTitleMusic[global.currGame]);
        else
            scrBGM(global.mGameTitleMusic[global.currGame], false);
    }
    
    if (menuStyle == 0)
    {
        menuOption[0] = scrStringManual("title_start_game", 0);
    }
    else if (menuStyle == 1)
    {
        menuOption[0] = scrStringManual("title_continue", 0);
        menuOption[1] = scrStringManual("title_new_game", 0);
        
        if (!newGameStarted)
        {
            menuAvail[0] = false;
            menuSel = 1;
        }
    }
    else if (menuStyle == 2)
    {
        menuOption[0] = scrStringManual("title_1player", 0);
        menuOption[1] = scrStringManual("title_2players", 0);
    }
    else if (menuStyle == 3)
    {
        menuOption[0] = scrStringManual("title_game_start", 0);
        menuOption[1] = scrStringManual("title_high_scores", 0);
    }
    else if (menuStyle == 4)
    {
        menuOption[0] = scrStringManual("title_1player", 0);
        menuOption[1] = scrStringManual("title_2players", 0);
        menuOption[2] = scrStringManual("title_high_scores", 0);
    }
    else if (menuStyle == 5)
    {
        menuOption[0] = scrStringManual("title_1player", 0);
        menuOption[1] = scrStringManual("title_2players", 0);
        menuOption[2] = scrStringManual("title_1-3p_hotseat", 0);
    }
    else if (menuStyle == 6)
    {
        menuOption[0] = scrStringManual("title_1player", 0);
        menuOption[1] = scrStringManual("title_vs", 0);
        menuOption[2] = scrStringManual("title_coop", 0);
        menuOption[3] = scrStringManual("title_options", 0);
    }
    else if (menuStyle == 7)
    {
        menuOption[0] = scrStringManual("title_1p_journey", 0);
        menuOption[1] = scrStringManual("title_2p_battle", 0);
    }
    else if (menuStyle == 8)
    {
        menuOption[0] = scrStringManual("title_1player", 0);
        menuOption[1] = scrStringManual("title_2players", 0);
        menuOption[2] = scrStringManual("title_custom", 0);
    }
    else if (menuStyle == 9)
    {
        menuOption[0] = scrStringManual("title_1player", 0);
        menuOption[1] = scrStringManual("title_2players", 0);
        menuOption[2] = scrStringManual("title_options", 0);
    }
    else if (menuStyle == 10)
    {
        menuOption[0] = scrStringManual("title_prologue", 0);
        menuOption[1] = scrStringManual("title_1player", 0);
        menuOption[2] = scrStringManual("title_2players", 0);
        menuOption[3] = scrStringManual("title_high_scores", 0);
        menuSel = 1;
    }
    else if (menuStyle == 11)
    {
        menuOption[0] = scrStringManual("title_1player", 0);
        menuOption[1] = scrStringManual("title_2players", 0);
        menuOption[2] = scrStringManual("title_p1_input", 0);
        menuToggle[2] = 0;
        menuOption[3] = scrStringManual("title_p2_input", 0);
        menuToggle[3] = 0;
    }
    else if (menuStyle == 12)
    {
        menuOption[0] = scrStringManual("title_continue", 0);
        menuOption[1] = scrStringManual("title_new_game", 0);
        menuOption[2] = scrStringManual("title_2p_versus", 0);
        
        if (!newGameStarted)
        {
            menuAvail[0] = false;
            menuSel = 1;
        }
    }
    else if (menuStyle == 13)
    {
        menuOption[0] = scrStringManual("title_continue", 0);
        menuOption[1] = scrStringManual("title_new_game", 0);
        menuOption[2] = scrStringManual("title_2p_versus", 0);
        menuOption[3] = scrStringManual("title_custom", 0);
        
        if (!newGameStarted)
        {
            menuAvail[0] = false;
            menuSel = 1;
        }
    }
    else if (menuStyle == 14)
    {
        menuOption[0] = scrStringManual("title_continue", 0);
        menuOption[1] = scrStringManual("title_new_game", 0);
        menuOption[2] = scrStringManual("title_custom", 0);
        
        if (!newGameStarted)
        {
            menuAvail[0] = false;
            menuSel = 1;
        }
    }
    else if (menuStyle == 15)
    {
        menuOption[0] = scrStringManual("title_1p_continue", 0);
        menuOption[1] = scrStringManual("title_2p_continue", 0);
        menuOption[2] = scrStringManual("title_1p_new_game", 0);
        menuOption[3] = scrStringManual("title_2p_new_game", 0);
        
        if (!newGameStarted)
            menuAvail[0] = false;
        
        if (!newGame2PStarted)
            menuAvail[1] = false;
        
        if (newGameStarted)
            menuSel = 0;
        else
            menuSel = 2;
    }
    else if (menuStyle == 16)
    {
        menuOption[0] = scrStringManual("title_1p_arena", 0);
        menuOption[1] = scrStringManual("title_2p_chicken", 0);
    }
    else if (menuStyle == 17)
    {
        menuOption[0] = scrStringManual("title_1player", 0);
        menuOption[1] = scrStringManual("title_coop", 0);
        menuOption[2] = scrStringManual("title_vs", 0);
    }
    else
    {
        menuOption[0] = "INVALID MENU STYLE";
    }
    
    menuSelBot = array_length(menuOption) - 1;
    menuToggleX = 0;
    
    for (var i = 0; i <= menuSelBot; i++)
    {
        if (menuToggle[i] == 0)
            menuToggleX = max(menuToggleX, (8 * string_length(menuOption[i])) + 16);
    }
    
    inputPause = global.mGameTitleInputPauseTime[global.currGame];
    
    if (global.mGameTitleSlideTime[global.currGame] > 0 && timeUntilIntro == 0)
    {
        if (global.mGameTitleSlideStyle[global.currGame] == 0)
        {
            titleX = 0;
            titleY = -216;
            scrSwitchSub(SUB_DROPDOWN);
        }
        else if (global.mGameTitleSlideStyle[global.currGame] == 1)
        {
            titleX = -384;
            titleY = 0;
            scrSwitchSub(SUB_SLIDERIGHT);
        }
    }
    else
    {
        titleX = 0;
        titleY = 0;
        scrSwitchSub(SUB_TITLE);
    }
}
else if (substate == SUB_DROPDOWN)
{
    stateCounter++;
    var dropTime = global.mGameTitleSlideTime[global.currGame];
    titleY = lerp(-216, 0, stateCounter / dropTime);
    titleY = round(titleY);
    titleY = min(titleY, 0);
    
    if (titleY == 0)
        scrSwitchSub(SUB_TITLE);
    
    if (inputPause)
        inputPause--;
}
else if (substate == SUB_SLIDERIGHT)
{
    stateCounter++;
    var slideTime = global.mGameTitleSlideTime[global.currGame];
    titleX = lerp(-384, 0, stateCounter / slideTime);
    titleX = round(titleX);
    titleX = min(titleX, 0);
    
    if (titleX == 0)
        scrSwitchSub(SUB_TITLE);
    
    if (inputPause)
        inputPause--;
}
else if (substate == SUB_TITLE)
{
    attractTimer++;
    introTimer++;
    
    if (scrInputAny())
        attractTimer = 0;
    
    if (inputPause)
        inputPause--;
    
    if (timeUntilAttract && attractTimer >= timeUntilAttract)
    {
        global.attractMode = true;
        global.numPlayers = 1;
        scrSwitchState(STATE_START_GAME);
        exit;
    }
    
    if (timeUntilIntro && introTimer >= timeUntilIntro)
    {
        if (introStyle == 2 || introStyle == 3)
            global.playIntro = true;
        
        scrSwitchState(STATE_START_GAME);
        exit;
    }
    
    event_user(10);
    
    if (inputPause == 0)
    {
        var _menuSelPrevious = menuSel;
        
        do
            menuSel = scrVertNav(menuSel, menuSelBot);
        until (menuAvail[menuSel]);
        
        if (menuSel != _menuSelPrevious)
            scrSfx(soundNavi, 10);
        
        var _menuTogglePrevious = menuToggle[menuSel];
        
        if (fire2pressed)
        {
            if (newGameStarted && menuStyle == 1 && menuSel == 1)
                scrSwitchSub(SUB_CONFIRM);
            else if (newGameStarted && menuStyle == 12 && menuSel == 1)
                scrSwitchSub(SUB_CONFIRM);
            else if (newGameStarted && menuStyle == 13 && menuSel == 1)
                scrSwitchSub(SUB_CONFIRM);
            else if (newGameStarted && menuStyle == 14 && menuSel == 1)
                scrSwitchSub(SUB_CONFIRM);
            else if (newGameStarted && menuStyle == 15 && menuSel == 2)
                scrSwitchSub(SUB_CONFIRM);
            else if (newGame2PStarted && menuStyle == 15 && menuSel == 3)
                scrSwitchSub(SUB_CONFIRM);
            else if (menuStyle == 3 && menuSel == 1)
                scrSwitchState(STATE_HIGHSCORE);
            else if (menuStyle == 4 && menuSel == 2)
                scrSwitchState(STATE_HIGHSCORE);
            else if (menuStyle == 10 && menuSel == 3)
                scrSwitchState(STATE_HIGHSCORE);
            else if (menuStyle == 11 && menuSel >= 2)
                menuToggle[menuSel] = !menuToggle[menuSel];
            else
                scrSwitchSub(SUB_SELECTED);
        }
        
        if (pressLeft || pressRight)
        {
            if (menuStyle == 11 && menuSel >= 2)
                menuToggle[menuSel] = !menuToggle[menuSel];
        }
        
        if (menuToggle[menuSel] != _menuTogglePrevious)
            scrSfx(soundToggle, 10);
    }
}
else if (substate == SUB_CONFIRM)
{
    if (stateCounter == 0)
    {
        scrSfx(soundToggle, 10);
        scrDrawTextBoxSplit(scrStringManual("title_overwrite_warning", 0));
        
        with (oTextBox)
        {
            soundNavi = other.soundNavi;
            soundYes = other.soundSelect;
            soundNo = other.soundDeselect;
            yesNo = true;
            yesNoSprite = other.pointerSprite;
            height = 48;
            callerID = other.id;
        }
        
        yesNo = -1;
        stateCounter++;
    }
    
    if (stateCounter == 1)
    {
        if (yesNo == 0)
        {
            if (menuStyle != 15)
            {
                scrSaveReset(global.currGameID);
            }
            else
            {
                var _prefix;
                
                if (menuSel == 2)
                    _prefix = "p1";
                else
                    _prefix = "p2";
                
                scrSaveReset(global.currGameID, _prefix);
            }
            
            scrSwitchSub(SUB_SELECTED);
        }
        
        if (yesNo == 1)
            scrSwitchSub(SUB_TITLE);
    }
}
else if (substate == SUB_SELECTED)
{
    stateCounter++;
    muteBGM();
    event_user(10);
    
    if (introStyle == 1)
        stateCounter = 90;
    
    if (stateCounter == 1)
        scrSfx(soundSelect, 20);
    
    if (stateCounter >= 60)
    {
        global.numPlayers = 1;
        
        if (menuStyle == 2 && menuSel == 1)
            global.numPlayers = 2;
        
        if (menuStyle == 4 && menuSel == 1)
            global.numPlayers = 2;
        
        if (menuStyle == 5 && menuSel == 1)
            global.numPlayers = 2;
        
        if (menuStyle == 6 && menuSel == 1)
            global.numPlayers = 2;
        
        if (menuStyle == 7 && menuSel == 1)
            global.numPlayers = 2;
        
        if (menuStyle == 8 && menuSel == 1)
            global.numPlayers = 2;
        
        if (menuStyle == 9 && menuSel == 1)
            global.numPlayers = 2;
        
        if (menuStyle == 10 && menuSel == 2)
            global.numPlayers = 2;
        
        if (menuStyle == 11 && menuSel == 1)
            global.numPlayers = 2;
        
        if (menuStyle == 12 && menuSel == 2)
            global.numPlayers = 2;
        
        if (menuStyle == 13 && menuSel == 2)
            global.numPlayers = 2;
        
        if (menuStyle == 15 && menuSel == 1)
            global.numPlayers = 2;
        
        if (menuStyle == 15 && menuSel == 3)
            global.numPlayers = 2;
        
        if (menuStyle == 16 && menuSel == 1)
            global.numPlayers = 2;
        
        if (menuStyle == 17 && menuSel == 1)
            global.numPlayers = 4;
        
        if (menuStyle == 5 && menuSel == 2)
            global.numPlayers = 3;
        
        if (menuStyle == 6 && menuSel == 2)
            global.numPlayers = 4;
        
        if (menuStyle == 17 && menuSel == 2)
            global.numPlayers = 2;
        
        if (menuStyle == 6 && menuSel == 3)
            global.numPlayers = 0;
        
        if (menuStyle == 8 && menuSel == 2)
            global.numPlayers = 0;
        
        if (menuStyle == 9 && menuSel == 2)
            global.numPlayers = 0;
        
        if (menuStyle == 10 && menuSel == 0)
            global.numPlayers = 0;
        
        if (menuStyle == 13 && menuSel == 3)
            global.numPlayers = 0;
        
        if (menuStyle == 14 && menuSel == 2)
            global.numPlayers = 0;
        
        if (menuStyle == 17 && menuSel == 3)
            global.numPlayers = 0;
        
        scrSwitchSub(SUB_BUFFER);
    }
}
else if (substate == SUB_BUFFER)
{
    if (stateCounter++ >= 30)
        scrSwitchState(STATE_START_GAME);
}
