SUB_INIT = 0;
SUB_NAME_ENTER = 1;

if (substate == SUB_INIT)
{
    drawMenu = true;
    scrMenuCreate(scrString("menu_head_profile_name"), 0);
    nameSelJpMode = 0;
    nameSelX = 0;
    nameSelY = 0;
    origFileName = global.currFileName;
    scrSwitchSub(SUB_NAME_ENTER);
}
else if (substate == SUB_NAME_ENTER)
{
    stateCounter++;
    var _nameSelPrev = nameSelX + nameSelY;
    
    if (global.language == global.LANG_JAPANESE)
    {
        var x_delta = 0;
        var y_delta = 0;
        
        if (pressLeft)
            x_delta = -1;
        else if (pressRight)
            x_delta = 1;
        else if (pressUp)
            y_delta = -1;
        else if (pressDown)
            y_delta = 1;
        
        if (x_delta != 0 || y_delta != 0)
        {
            var valid_position = function(arg0, arg1)
            {
                if (arg1 == 65)
                    return false;
                
                if (arg1 == 66)
                    return false;
                
                if (arg1 == 67)
                    return false;
                
                if (arg1 == 69)
                    return false;
                
                if (arg0 == 0)
                {
                    if (arg1 == 63)
                        return false;
                    
                    if (arg1 == 64)
                        return false;
                    
                    if (arg1 > 35 && arg1 < 60)
                        return false;
                }
                
                return true;
            };
            
            var _sel;
            
            do
            {
                nameSelX = scrWrap(nameSelX + x_delta, 12);
                nameSelY = scrWrap(nameSelY + y_delta, 6);
                _sel = nameSelX + (nameSelY * 12);
            }
            until (valid_position(nameSelJpMode, _sel));
        }
        
        if ((nameSelX + nameSelY) != _nameSelPrev)
            scrSfxLibrary(soundNavi[currentSoundSet]);
        
        if (fire1pressed)
        {
            scrSfxLibrary(soundSubExit[currentSoundSet]);
            global.currFileName = origFileName;
            scrSwitchState(statePrev);
            exit;
        }
        
        if (pressStart)
        {
            global.currFileName = origFileName;
            scrSwitchState(STATE_UNPAUSE);
            exit;
        }
        
        if (fire2pressed)
        {
            var _sel = nameSelX + (nameSelY * 12);
            var selectSoundTrig = false;
            var file_name = global.currFileName;
            var file_name_length = string_length(file_name);
            
            if (_sel == 63 || _sel == 64)
            {
                var _newChr = string_char_at(file_name, file_name_length);
                
                if (_sel == 63)
                    _newChr = get_dakuten(_newChr);
                else
                    _newChr = get_handakuten(_newChr);
                
                if (_newChr != "")
                    global.currFileName = string_copy(file_name, 1, file_name_length - 1) + _newChr;
            }
            else if (_sel == 70)
            {
                if (file_name_length > 0)
                {
                    scrSfxLibrary(soundValue[currentSoundSet]);
                    global.currFileName = string_copy(file_name, 1, file_name_length - 1);
                }
            }
            else if (_sel == 71)
            {
                scrSfxLibrary(soundSet[currentSoundSet]);
                scrSwitchState(statePrev);
            }
            else if (_sel == 68)
            {
                nameSelJpMode = ++nameSelJpMode % 3;
            }
            else if (file_name_length < global.MAX_PROFILE_NAME_LENGTH)
            {
                var _chr = " ";
                
                if (nameSelJpMode == 0)
                {
                    switch (_sel)
                    {
                        case 0:
                            _chr = "A";
                            break;
                        
                        case 1:
                            _chr = "B";
                            break;
                        
                        case 2:
                            _chr = "C";
                            break;
                        
                        case 3:
                            _chr = "D";
                            break;
                        
                        case 4:
                            _chr = "E";
                            break;
                        
                        case 5:
                            _chr = "F";
                            break;
                        
                        case 6:
                            _chr = "G";
                            break;
                        
                        case 7:
                            _chr = "H";
                            break;
                        
                        case 8:
                            _chr = "I";
                            break;
                        
                        case 9:
                            _chr = "J";
                            break;
                        
                        case 10:
                            _chr = "K";
                            break;
                        
                        case 11:
                            _chr = "L";
                            break;
                        
                        case 12:
                            _chr = "M";
                            break;
                        
                        case 13:
                            _chr = "N";
                            break;
                        
                        case 14:
                            _chr = "O";
                            break;
                        
                        case 15:
                            _chr = "P";
                            break;
                        
                        case 16:
                            _chr = "Q";
                            break;
                        
                        case 17:
                            _chr = "R";
                            break;
                        
                        case 18:
                            _chr = "S";
                            break;
                        
                        case 19:
                            _chr = "T";
                            break;
                        
                        case 20:
                            _chr = "U";
                            break;
                        
                        case 21:
                            _chr = "V";
                            break;
                        
                        case 22:
                            _chr = "W";
                            break;
                        
                        case 23:
                            _chr = "X";
                            break;
                        
                        case 24:
                            _chr = "Y";
                            break;
                        
                        case 25:
                            _chr = "Z";
                            break;
                        
                        case 26:
                            _chr = "0";
                            break;
                        
                        case 27:
                            _chr = "1";
                            break;
                        
                        case 28:
                            _chr = "2";
                            break;
                        
                        case 29:
                            _chr = "3";
                            break;
                        
                        case 30:
                            _chr = "4";
                            break;
                        
                        case 31:
                            _chr = "5";
                            break;
                        
                        case 32:
                            _chr = "6";
                            break;
                        
                        case 33:
                            _chr = "7";
                            break;
                        
                        case 34:
                            _chr = "8";
                            break;
                        
                        case 35:
                            _chr = "9";
                            break;
                        
                        case 60:
                            _chr = "～";
                            break;
                        
                        case 61:
                            _chr = "?";
                            break;
                        
                        case 62:
                            _chr = "!";
                            break;
                    }
                }
                else if (nameSelJpMode == 2)
                {
                    _chr = global.katakana_lut[_sel];
                }
                else
                {
                    _chr = global.hiragana_lut[_sel];
                }
                
                scrSfxLibrary(soundToggle[currentSoundSet]);
                global.currFileName += _chr;
            }
        }
    }
    else
    {
        if (pressUp)
        {
            nameSelY--;
            
            if (nameSelY < 0)
                nameSelY = 4;
        }
        else if (pressDown)
        {
            nameSelY++;
            
            if (nameSelY > 4)
                nameSelY = 0;
        }
        else if (pressLeft)
        {
            nameSelX--;
            
            if (nameSelX < 0)
                nameSelX = 7;
        }
        else if (pressRight)
        {
            nameSelX++;
            
            if (nameSelX > 7)
                nameSelX = 0;
        }
        
        if ((nameSelX + nameSelY) != _nameSelPrev)
            scrSfxLibrary(soundNavi[currentSoundSet]);
        
        if (fire1pressed)
        {
            scrSfxLibrary(soundSubExit[currentSoundSet]);
            global.currFileName = origFileName;
            scrSwitchState(statePrev);
            exit;
        }
        
        if (pressStart)
        {
            global.currFileName = origFileName;
            scrSwitchState(STATE_UNPAUSE);
            exit;
        }
        
        if (fire2pressed)
        {
            var selectSoundTrig = false;
            
            if (string_length(global.currFileName) < global.MAX_PROFILE_NAME_LENGTH)
            {
                if ((nameSelX + (nameSelY * 8)) < 26)
                {
                    scrSfxLibrary(soundToggle[currentSoundSet]);
                    global.currFileName += chr(65 + nameSelX + (nameSelY * 8));
                }
                else if ((nameSelX + (nameSelY * 8)) > 25 && (nameSelX + (nameSelY * 8)) < 36)
                {
                    scrSfxLibrary(soundToggle[currentSoundSet]);
                    global.currFileName += chr(22 + nameSelX + (nameSelY * 8));
                }
                else if ((nameSelX + (nameSelY * 8)) == 36)
                {
                    scrSfxLibrary(soundToggle[currentSoundSet]);
                    global.currFileName += " ";
                }
                else if ((nameSelX + (nameSelY * 8)) == 37)
                {
                    scrSfxLibrary(soundToggle[currentSoundSet]);
                    global.currFileName += "!";
                }
            }
            
            if ((nameSelX + (nameSelY * 8)) == 38)
            {
                if (string_length(global.currFileName) > 0)
                {
                    scrSfxLibrary(soundValue[currentSoundSet]);
                    global.currFileName = string_copy(global.currFileName, 1, string_length(global.currFileName) - 1);
                }
            }
            
            if ((nameSelX + (nameSelY * 8)) == 39)
            {
                scrSfxLibrary(soundSet[currentSoundSet]);
                scrSwitchState(statePrev);
            }
        }
    }
}
