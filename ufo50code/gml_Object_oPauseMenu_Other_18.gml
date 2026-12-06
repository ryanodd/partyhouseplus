SUB_INIT = 0;
SUB_RESET = 1;
SUB_ENTER = 2;
SUB_EVAL = 3;
SUB_RESULT_GOOD = 4;
SUB_RESULT_ERROR = 5;
SUB_RESULT_BAD_PARAM = 6;
SUB_RESULT_BAD_PAGE = 6.5;
SUB_RESULT_NO_ACCESS = 7;
SUB_RESULT_LOC_INACCESSIBLE = 7.5;
SUB_RESULT_RUNNING = 8;
SUB_RESULT_DISABLED = 9;
SUB_UNPAUSE = 10;
SUB_BACK_FROM_CRASH = 11;
SUB_BACK_FROM_CRASH_2 = 12;
SUB_BACK_FROM_CRASH_3 = 13;

if (substate == SUB_INIT)
{
    if (texturegroup_get_status(global.TEXTUREGROUP[global.currGameID]) != 3)
        exit;
    
    pauseSoundTrig = true;
    drawMenu = false;
    cheatGameID = 0;
    drawMemory = true;
    drawLegIcon = false;
    drawPuzzle = false;
    scrSwitchSub(SUB_RESET);
}

if (substate == SUB_RESET)
{
    termCode = "        ";
    termCodeCurrChar = 0;
    termCodeLen = 8;
    termSelX = 0;
    termSelY = 0;
    
    if (global.crashToTerminal)
        scrSwitchSub(SUB_BACK_FROM_CRASH);
    else
        scrSwitchSub(SUB_ENTER);
}
else if (substate == SUB_ENTER)
{
    var _termSelPrev = termSelX + termSelY;
    
    if (pressUp)
        termSelY--;
    else if (pressDown)
        termSelY++;
    else if (pressLeft)
        termSelX--;
    else if (pressRight)
        termSelX++;
    
    if ((termSelX + termSelY) != _termSelPrev)
    {
        scrSfxLibrary(sfx__libTerminal00a);
        termSelX = scrWrap(termSelX, 8);
        termSelY = scrWrap(termSelY, 5);
    }
    
    if (fire1pressed)
    {
        scrSfxLibrary(soundSubExit[currentSoundSet]);
        
        if (scrInGame())
            scrSwitchState(STATE_ROOT_GAME);
        else
            scrSwitchState(STATE_ROOT_LIBRARY);
        
        exit;
    }
    else if (pressStart)
    {
        scrSwitchSub(SUB_UNPAUSE);
        exit;
    }
    
    if (fire2pressed)
    {
        var codeEnd = false;
        var selectSoundTrig = false;
        
        if ((termSelX + (termSelY * 8)) < 26)
        {
            termCode = string_delete(termCode, termCodeCurrChar + 1, 1);
            termCode = string_insert(chr(65 + termSelX + (termSelY * 8)), termCode, termCodeCurrChar + 1);
            termCodeCurrChar += 1;
            
            if (termCodeCurrChar == termCodeLen)
                codeEnd = true;
            else
                selectSoundTrig = true;
        }
        else if ((termSelX + (termSelY * 8)) > 25 && (termSelX + (termSelY * 8)) < 36)
        {
            termCode = string_delete(termCode, termCodeCurrChar + 1, 1);
            termCode = string_insert(chr(22 + termSelX + (termSelY * 8)), termCode, termCodeCurrChar + 1);
            termCodeCurrChar += 1;
            
            if (termCodeCurrChar == termCodeLen)
                codeEnd = true;
            else
                selectSoundTrig = true;
        }
        else if ((termSelX + (termSelY * 8)) == 36)
        {
            termCode = string_delete(termCode, termCodeCurrChar + 1, 1);
            termCode = string_insert("?", termCode, termCodeCurrChar + 1);
            termCodeCurrChar += 1;
            
            if (termCodeCurrChar == termCodeLen)
                codeEnd = true;
            else
                selectSoundTrig = true;
        }
        else if ((termSelX + (termSelY * 8)) == 37)
        {
            termCode = string_delete(termCode, termCodeCurrChar + 1, 1);
            termCode = string_insert("!", termCode, termCodeCurrChar + 1);
            termCodeCurrChar += 1;
            
            if (termCodeCurrChar == termCodeLen)
                codeEnd = true;
            else
                selectSoundTrig = true;
        }
        else if ((termSelX + (termSelY * 8)) == 38)
        {
            if (termCodeCurrChar > 0)
            {
                termCodeCurrChar -= 1;
                termCode = string_delete(termCode, termCodeCurrChar + 1, 1);
                termCode = string_insert(" ", termCode, termCodeCurrChar + 1);
            }
            
            scrSfxLibrary(sfx__libTerminal00c);
        }
        else if ((termSelX + (termSelY * 8)) == 39)
        {
            termCodeCurrChar = 0;
            termCode = "        ";
            scrSfxLibrary(sfx__libTerminal00d);
        }
        
        if (selectSoundTrig)
            scrSfxLibrary(sfx__libTerminal00b);
        
        if (codeEnd)
            scrSwitchSub(SUB_EVAL);
    }
}
else if (substate == SUB_EVAL)
{
    drawMemory = false;
    evalID = scrTermWarpCode(termCode);
    evalInfo = scrTermInfoCode(termCode);
    
    if (evalID > 0)
    {
        scrSfxLibrary(sfx__libTerminal00f);
        scrSwitchSub(SUB_RESULT_GOOD);
    }
    else if (is_array(evalInfo))
    {
        scrSfxLibrary(sfx__libTerminal00f);
        scrSwitchSub(SUB_RESULT_GOOD);
    }
    else
    {
        scrSfxLibrary(sfx__libTerminal00e);
        
        if (evalID == -1 || evalInfo == -1)
            scrSwitchSub(SUB_RESULT_BAD_PARAM);
        else if (evalID == -2 || evalInfo == -2)
            scrSwitchSub(SUB_RESULT_NO_ACCESS);
        else if (evalID == -3 || evalInfo == -3)
            scrSwitchSub(SUB_RESULT_RUNNING);
        else if (evalID == -4 || evalInfo == -4)
            scrSwitchSub(SUB_RESULT_DISABLED);
        else if (evalID == -5 || evalInfo == -5)
            scrSwitchSub(SUB_RESULT_BAD_PAGE);
        else if (evalID == -6 || evalInfo == -6)
            scrSwitchSub(SUB_RESULT_LOC_INACCESSIBLE);
        else
            scrSwitchSub(SUB_RESULT_ERROR);
    }
}
else if (substate == SUB_RESULT_GOOD)
{
    stateCounter++;
    var warping_to_game = evalID >= 1 && evalID <= 51;
    
    if (stateCounter == 1)
    {
        var str = string_line_breaks(scrString("term_good_code"), 12, 4);
        scrTermOutputClear();
        scrTermOutputInsert(str[0], 0, 1);
        scrTermOutputInsert(str[1], 1, 1);
        scrTermOutputInsert(str[2], 2, 1);
        scrTermOutputInsert(str[3], 3, 1);
        
        if (warping_to_game)
        {
            if (global.currGameID != evalID)
                unload_datagroup(global.currGameID, true, true);
            
            load_datagroup(evalID, true, true);
        }
    }
    
    if (stateCounter == 96)
    {
        if (warping_to_game)
        {
            global.memoryMessage = scrGetMemoryMessage(evalID);
            scrTermOutputGen();
            pageNum = max(0, global.memoryMessagePage - 2);
        }
    }
    
    if (stateCounter >= 96)
    {
        drawMemory = true;
        
        if ((stateCounter % 8) == 0)
        {
            pageNum++;
            
            if (pageNum >= array_length(memoryOutput))
                pageNum = 0;
        }
    }
    
    if (stateCounter >= 122)
    {
        pageNum = pageNumTarget;
        scrOpenAccount();
        scrWriteAccount("usedTerminal", true);
        scrCloseAccount();
        scrCheckForAch();
        
        if (evalID > 0)
        {
            with (oAudioHandler)
            {
                if (libraryBgmPlaying)
                {
                    if (audio_is_playing(bgmLibraryNormal))
                        audio_stop_sound(bgmLibraryNormal);
                    
                    if (audio_is_playing(bgmLibraryGarden))
                        audio_stop_sound(bgmLibraryGarden);
                    
                    if (audio_is_playing(bgmLibraryInfinity))
                        audio_stop_sound(bgmLibraryInfinity);
                    
                    libraryBgmPlaying = false;
                }
            }
            
            muteAll();
            scrUnpause();
            
            if (scrInGame())
            {
                if (evalID != 52)
                    scrExitToLibrary(false);
                else
                    scrExitToLibrary();
            }
            
            if (warping_to_game)
            {
                var _getGameID = evalID;
                var _getGame = 0;
                
                for (var i = 1; i <= global.NUM_GAMES; i++)
                {
                    if (global.mGameID[i] == _getGameID)
                        _getGame = i;
                }
                
                scrSaveTimePlayed();
                
                if (global.cheatID > 0 && _getGameID != 51)
                {
                    global.cheatedNoSave = true;
                    global.cheatedNoLoad = true;
                    scrSaveNotification(-1);
                }
                else
                {
                    global.cheatedNoSave = false;
                    global.cheatedNoLoad = false;
                }
                
                var _result = scrPlayGame(_getGame);
                
                if (_result == false)
                {
                    scrClearCheats();
                    scrSwitchSub(SUB_RESULT_ERROR);
                }
            }
        }
        else if (is_array(evalInfo))
        {
            if (evalInfo[0] != "")
                drawMemory = false;
            else
                drawMemory = true;
            
            scrTermOutputClear();
            
            for (var i = 0; i < array_length(evalInfo); i++)
                scrTermOutputInsert(evalInfo[i], i, 1);
            
            scrSwitchSub(SUB_RESET);
        }
    }
}
else if (substate == SUB_RESULT_ERROR)
{
    stateCounter++;
    
    if (stateCounter == 1)
    {
        var str = string_line_breaks(scrString("term_bad_code"), 12, 4);
        scrTermOutputClear();
        scrTermOutputInsert(str[0], 0, 1);
        scrTermOutputInsert(str[1], 1, 1);
        scrTermOutputInsert(str[2], 2, 1);
        scrTermOutputInsert(str[3], 3, 1);
    }
    
    if (stateCounter == 120)
    {
        drawMemory = true;
        scrSwitchSub(SUB_RESET);
    }
}
else if (substate == SUB_RESULT_BAD_PARAM)
{
    stateCounter++;
    
    if (stateCounter == 1)
    {
        var str = string_line_breaks(scrString("term_bad_param"), 12, 4);
        scrTermOutputClear();
        scrTermOutputInsert(str[0], 0, 1);
        scrTermOutputInsert(str[1], 1, 1);
        scrTermOutputInsert(str[2], 2, 1);
        scrTermOutputInsert(str[3], 3, 1);
    }
    
    if (stateCounter == 120)
    {
        drawMemory = true;
        scrSwitchSub(SUB_RESET);
    }
}
else if (substate == SUB_RESULT_BAD_PAGE)
{
    stateCounter++;
    
    if (stateCounter == 1)
    {
        var str = string_line_breaks(scrString("term_bad_page"), 12, 4);
        scrTermOutputClear();
        scrTermOutputInsert(str[0], 0, 1);
        scrTermOutputInsert(str[1], 1, 1);
        scrTermOutputInsert(str[2], 2, 1);
        scrTermOutputInsert(str[3], 3, 1);
    }
    
    if (stateCounter == 120)
    {
        drawMemory = true;
        scrSwitchSub(SUB_RESET);
    }
}
else if (substate == SUB_RESULT_NO_ACCESS)
{
    stateCounter++;
    
    if (stateCounter == 1)
    {
        var str = string_line_breaks(scrString("term_access_denied"), 12, 4);
        scrTermOutputClear();
        scrTermOutputInsert(str[0], 0, 1);
        scrTermOutputInsert(str[1], 1, 1);
        scrTermOutputInsert(str[2], 2, 1);
        scrTermOutputInsert(str[3], 3, 1);
    }
    
    if (stateCounter == 120)
    {
        drawMemory = true;
        scrSwitchSub(SUB_RESET);
    }
}
else if (substate == SUB_RESULT_LOC_INACCESSIBLE)
{
    stateCounter++;
    
    if (stateCounter == 1)
    {
        var str = string_line_breaks(scrString("term_location_inaccessible"), 12, 4);
        scrTermOutputClear();
        scrTermOutputInsert(str[0], 0, 1);
        scrTermOutputInsert(str[1], 1, 1);
        scrTermOutputInsert(str[2], 2, 1);
        scrTermOutputInsert(str[3], 3, 1);
    }
    
    if (stateCounter == 120)
    {
        drawMemory = true;
        scrSwitchSub(SUB_RESET);
    }
}
else if (substate == SUB_RESULT_DISABLED)
{
    stateCounter++;
    
    if (stateCounter == 1)
    {
        var str = string_line_breaks(scrString("term_operation_disabled"), 12, 4);
        scrTermOutputClear();
        scrTermOutputInsert(str[0], 0, 1);
        scrTermOutputInsert(str[1], 1, 1);
        scrTermOutputInsert(str[2], 2, 1);
        scrTermOutputInsert(str[3], 3, 1);
    }
    
    if (stateCounter == 120)
    {
        drawMemory = true;
        scrSwitchSub(SUB_RESET);
    }
}
else if (substate == SUB_RESULT_RUNNING)
{
    stateCounter++;
    
    if (stateCounter == 1)
    {
        var str = string_line_breaks(scrString("term_already_running"), 12, 4);
        scrTermOutputClear();
        scrTermOutputInsert(str[0], 0, 1);
        scrTermOutputInsert(str[1], 1, 1);
        scrTermOutputInsert(str[2], 2, 1);
        scrTermOutputInsert(str[3], 3, 1);
    }
    
    if (stateCounter == 120)
    {
        drawMemory = true;
        scrSwitchSub(SUB_RESET);
    }
}
else if (substate == SUB_UNPAUSE)
{
    stateCounter++;
    
    if (stateCounter == 2)
        scrUnpause();
}
else if (substate == SUB_BACK_FROM_CRASH)
{
    scrTransition(-1, 15, 0, -2000, false);
    scrSwitchSub(SUB_BACK_FROM_CRASH_2);
}
else if (substate == SUB_BACK_FROM_CRASH_2)
{
    if (scrTransitionDone())
        scrSwitchSub(SUB_BACK_FROM_CRASH_3);
}
else if (substate == SUB_BACK_FROM_CRASH_3)
{
    stateCounter++;
    drawMemory = true;
    
    if ((stateCounter % 6) == 0)
    {
        pageNum++;
        
        if (pageNum >= array_length(memoryOutput))
            pageNum = 0;
    }
    
    if (stateCounter >= 60)
    {
        global.crashToTerminal = 0;
        pageNum = pageNumTarget;
        scrSwitchSub(SUB_RESET);
    }
}
