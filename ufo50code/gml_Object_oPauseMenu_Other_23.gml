SUB_INIT = 0;
SUB_INIT_MENU = 1;
SUB_NAV = 2;

if (substate == SUB_INIT)
{
    drawMenu = true;
    var _gameID = global.mGameID[global.currGame];
    scrOpenCurrFile();
    ctrlContent = false;
    LINE_WIDTH = 26;
    var _currLine = 0;
    
    for (var i = 0; i < 12; i++)
    {
        selControls[i] = scrString("info_controls_" + string(_gameID) + "_" + string(i + 1));
        
        if (selControls[i] != global.EXTERNAL_TEXT_ERROR)
        {
            var _firstLine = string_line_breaks(selControls[i], LINE_WIDTH, 1);
            ctrlContent[_currLine] = _firstLine[0];
            _currLine++;
            var _secondaryLines = selControls[i];
            _secondaryLines = string_delete(_secondaryLines, 1, string_length(_firstLine[0]));
            
            while (string_char_at(_secondaryLines, 1) == " ")
                _secondaryLines = string_delete(_secondaryLines, 1, 1);
            
            _secondaryLines = string_line_breaks(_secondaryLines, LINE_WIDTH - 3, -1);
            
            for (var j = 0; j < array_length(_secondaryLines); j++)
            {
                ctrlContent[_currLine] = "   " + _secondaryLines[j];
                _currLine++;
            }
        }
    }
    
    if ((global.currGameID == 49 && global.cheatID == 3) || (global.currGameID == 35 && global.cheatID == 3) || (global.currGameID == 3 && global.cheatID == 2))
    {
        ctrlContent = false;
        ctrlContent[0] = "RETURNED NO DATA";
    }
    
    scrCloseCurrFile();
    scrSwitchSub(SUB_INIT_MENU);
}
else if (substate == SUB_INIT_MENU)
{
    scrMenuCreate(scrString("menu_head_game_info"), 0);
    scrMenuSpacer(MENU_MEDIUM_SPACER);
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
    menuSel = OP_BACK;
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
            case OP_BACK:
                scrSfxLibrary(soundSubExit[currentSoundSet]);
                scrSwitchState(statePrev);
                break;
        }
    }
}
