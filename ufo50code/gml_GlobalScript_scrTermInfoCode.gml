function scrTermInfoCode(arg0)
{
    var code = arg0;
    var _output = false;
    var _cmd = string_copy(code, 1, 4);
    var _param = string_copy(code, 5, 4);
    drawLegIcon = false;
    drawPuzzle = false;
    
    if (_cmd == scrStringTermCmd("term_cmd_list"))
    {
        var _num = 0;
        
        for (var i = 1; i <= global.NUM_GAMES; i++)
        {
            var _gameID = global.mGameID[i];
            var _internalName = scrStringManual("game_internal_name_" + string(_gameID), 0);
            
            if (_param == _internalName)
                _num = i;
        }
        
        if (_param == "0000" || _param == scrStringTermCmd("term_cmd_main"))
        {
            _num = 0;
        }
        else if (_param == "GODB")
        {
            _num = 229;
        }
        else if (_param == "COLO")
        {
            _num = 1986;
        }
        else if (_param == "HOVR")
        {
            _num = 8377;
        }
        else if (_num == 0)
        {
            _num = string_digits(_param);
            
            if (_num != "")
                _num = floor(real(_num));
            else
                _num = 0;
            
            if (_param != "0000" && _num < 1)
                return -1;
        }
        
        for (var i = 0; i < TERM_LINES; i++)
        {
            _gameNum = _num + i;
            var _numString;
            
            if (_gameNum >= 1000)
                _numString = string(_gameNum);
            else if (_gameNum >= 100)
                _numString = "0" + string(_gameNum);
            else if (_gameNum >= 10)
                _numString = "00" + string(_gameNum);
            else
                _numString = "000" + string(_gameNum);
            
            var _internalName;
            
            if (_gameNum >= 1 && _gameNum <= global.NUM_GAMES)
            {
                var _gameID = global.mGameID[_gameNum];
                _internalName = scrStringManual("game_internal_name_" + string(_gameID), 0);
            }
            else if (_gameNum == 0)
            {
                _internalName = scrStringManual("game_internal_name_0", 0);
            }
            else if (_gameNum == 229)
            {
                _internalName = "GODB";
            }
            else if (_gameNum == 1986)
            {
                _internalName = "COLO";
            }
            else if (_gameNum == 8377)
            {
                _internalName = "HOVR";
            }
            else
            {
                _internalName = "NONE";
            }
            
            scrTermOutputClear();
            _output[i] = _numString + "=" + _internalName;
        }
        
        termListPos = _num + TERM_LINES;
    }
    
    if (_cmd == scrStringTermCmd("term_cmd_desc") || _cmd == scrStringTermCmd("term_cmd_hist") || _cmd == scrStringTermCmd("term_cmd_info") || _cmd == scrStringTermCmd("term_cmd_help"))
    {
        var _num = string_digits(_param);
        
        if (_num != "")
            _num = floor(real(_num));
        else
            _num = 0;
        
        var _foundID = false;
        var _foundNum = false;
        
        for (var i = 1; i <= global.NUM_GAMES; i++)
        {
            var _gameID = global.mGameID[i];
            var _internalName = scrStringManual("game_internal_name_" + string(_gameID), 0);
            
            if (_param == _internalName)
            {
                _foundID = _gameID;
                _foundNum = i;
            }
        }
        
        if (!_foundID)
        {
            if (_param == "0000" || _param == scrStringTermCmd("term_cmd_main"))
            {
                _foundID = 0;
                _foundNum = 0;
            }
            else if (_num >= 1)
            {
                if (_num >= 1 && _num <= global.NUM_GAMES)
                {
                    _foundID = global.mGameID[_num];
                    _foundNum = _num;
                }
            }
        }
        
        if (_foundID || _param == "0000" || _param == scrStringTermCmd("term_cmd_main"))
        {
            scrTermOutputClear();
            
            if (_cmd == scrStringTermCmd("term_cmd_desc"))
            {
                _output = scrStringSplit("game_description_" + string(_foundID), TERM_LINE_LENGTH, TERM_LINES);
            }
            else if (_cmd == scrStringTermCmd("term_cmd_hist"))
            {
                _output = scrStringSplit("game_history_" + string(_foundID), TERM_LINE_LENGTH, TERM_LINES);
            }
            else if (_cmd == scrStringTermCmd("term_cmd_info"))
            {
                var _numString;
                
                if (_foundNum >= 1000)
                    _numString = string(_foundNum);
                else if (_foundNum >= 100)
                    _numString = "0" + string(_foundNum);
                else if (_foundNum >= 10)
                    _numString = "00" + string(_foundNum);
                else
                    _numString = "000" + string(_foundNum);
                
                _output[0] = scrString("game_internal_name_" + string(_foundID)) + scrString("term_info_file_extension");
                _output[1] = "";
                _output[2] = scrStringManual("term_info_file", 0);
                _output[3] = ">" + string(_numString);
                
                if (_param != "0000" && _param != scrStringTermCmd("term_cmd_main"))
                {
                    _output[4] = scrStringManual("term_info_title", 0);
                    var _title = global.mGameTitle[_foundNum];
                    _title = string_line_breaks(_title, 11, 2);
                    _output[5] = ">" + _title[0];
                    _output[6] = ">" + _title[1];
                    _output[7] = scrStringManual("term_info_year", 0);
                    _output[8] = ">" + string(floor(global.mGameYear[_foundNum]));
                    _output[9] = scrStringManual("term_info_multi", 0);
                    _output[10] = ">" + string(global.mGameMultiplayer[_foundNum]);
                }
                else
                {
                    _output[4] = scrStringManual("term_info_title", 0);
                    _output[5] = ">" + scrString("game_name_0");
                    _output[6] = ">";
                    _output[7] = scrStringManual("term_info_year", 0);
                    _output[8] = ">1989";
                    _output[9] = scrStringManual("term_info_multi", 0);
                    _output[10] = ">1";
                }
            }
            else if (_cmd == scrStringTermCmd("term_cmd_help"))
            {
                _output[0] = scrStringTermCmd("term_cmd_help") + "-" + string(_param);
                _output[1] = scrStringTermCmd("term_cmd_list") + "-" + string(_param);
                _output[2] = scrStringTermCmd("term_cmd_info") + "-" + string(_param);
                _output[3] = scrStringTermCmd("term_cmd_desc") + "-" + string(_param);
                _output[4] = scrStringTermCmd("term_cmd_hist") + "-" + string(_param);
                _output[5] = scrStringTermCmd("term_cmd_exec") + "-" + string(_param);
                _output[6] = "*" + scrStringTermCmd("term_cmd_copy") + "-" + string(_param);
                _output[7] = "*" + scrStringTermCmd("term_cmd_name") + "-" + string(_param);
                _output[8] = "*" + scrStringTermCmd("term_cmd_move") + "-" + string(_param);
                _output[9] = "*" + scrStringTermCmd("term_cmd_edit") + "-" + string(_param);
                _output[10] = "*" + scrStringTermCmd("term_cmd_wipe") + "-" + string(_param);
            }
        }
        else if (_param == "0229" || _param == "GODB" || _param == "1986" || _param == "COLO" || _param == "8377" || _param == "HOVR")
        {
            if (_cmd == scrStringTermCmd("term_cmd_help"))
            {
                _output[0] = scrStringTermCmd("term_cmd_help") + "-" + string(_param);
                _output[1] = scrStringTermCmd("term_cmd_list") + "-" + string(_param);
                _output[2] = scrStringTermCmd("term_cmd_info") + "-" + string(_param);
                _output[3] = scrStringTermCmd("term_cmd_desc") + "-" + string(_param);
                _output[4] = scrStringTermCmd("term_cmd_hist") + "-" + string(_param);
                _output[5] = scrStringTermCmd("term_cmd_exec") + "-" + string(_param);
                _output[6] = "*" + scrStringTermCmd("term_cmd_copy") + "-" + string(_param);
                _output[7] = "*" + scrStringTermCmd("term_cmd_name") + "-" + string(_param);
                _output[8] = "*" + scrStringTermCmd("term_cmd_move") + "-" + string(_param);
                _output[9] = "*" + scrStringTermCmd("term_cmd_edit") + "-" + string(_param);
                _output[10] = "*" + scrStringTermCmd("term_cmd_wipe") + "-" + string(_param);
            }
            else if (_cmd == scrStringTermCmd("term_cmd_info"))
            {
                if (_param == "0229" || _param == "GODB")
                    _output[0] = "GODB.UFO";
                else if (_param == "1986" || _param == "COLO")
                    _output[0] = "COLO.UFO";
                else if (_param == "8377" || _param == "HOVR")
                    _output[0] = "HOVR.UFO";
                
                _output[1] = "";
                _output[2] = scrStringManual("term_info_file", 0);
                
                if (_param == "0229" || _param == "GODB")
                    _output[3] = ">0229";
                else if (_param == "1986" || _param == "COLO")
                    _output[3] = ">1986";
                else if (_param == "8377" || _param == "HOVR")
                    _output[3] = ">8377";
                
                _output[4] = scrStringManual("term_info_title", 0);
                
                if (_param == "0229" || _param == "GODB")
                    _output[5] = ">GODSBLOOD";
                else if (_param == "1986" || _param == "COLO")
                    _output[5] = ">COLOR RACER";
                else if (_param == "8377" || _param == "HOVR")
                    _output[5] = ">HOVER";
                
                _output[6] = ">";
                _output[7] = scrStringManual("term_info_year", 0);
                
                if (_param == "0229" || _param == "GODB")
                    _output[8] = ">1988";
                else if (_param == "1986" || _param == "COLO")
                    _output[8] = ">1983";
                else if (_param == "8377" || _param == "HOVR")
                    _output[8] = ">1985";
                
                _output[9] = scrStringManual("term_info_multi", 0);
                _output[10] = ">0";
            }
            else
            {
                _output[0] = "RETURNED NO ";
                _output[1] = "DATA.";
            }
        }
        else
        {
            return -1;
        }
    }
    
    if (_cmd == scrStringTermCmd("term_cmd_read"))
    {
        var _paramStart = string_copy(_param, 1, 2);
        var _paramEnd = string_copy(_param, 3, 2);
        
        if (_paramStart != scrString("term_cmd_page"))
            return -5;
        
        var _num = string_digits(_paramEnd);
        
        if (_num == "")
            _num = 0;
        else
            _num = floor(real(_num));
        
        if (_paramEnd == "00")
            _num = 0;
        else if (_num < 1)
            return -5;
        
        if (_num >= TERM_PAGES)
            return -5;
        
        pageNumTarget = _num;
        drawMemory = true;
        _output[0] = "";
    }
    
    if (_cmd == scrStringTermCmd("term_cmd_copy") || _cmd == scrStringTermCmd("term_cmd_wipe") || _cmd == scrStringTermCmd("term_cmd_name") || _cmd == scrStringTermCmd("term_cmd_move") || _cmd == scrStringTermCmd("term_cmd_edit"))
        return -4;
    
    if (code == scrString("game_cheat_51_0"))
    {
        _output[0] = "............";
        _output[1] = "............";
        _output[2] = "............";
        _output[3] = "............";
        _output[4] = "............";
        _output[5] = "............";
        _output[6] = ".0000000000.";
        _output[7] = ".0000000000.";
        _output[8] = ".0000000000.";
        _output[9] = ".0000000000.";
        _output[10] = ".0000100000.";
        drawLegIcon = true;
    }
    
    if (code == "LANCEL0T")
    {
        _output[0] = "............";
        _output[1] = "............";
        _output[2] = "............";
        _output[3] = "............";
        _output[4] = "............";
        _output[5] = "............";
        _output[6] = "............";
        _output[7] = "............";
        _output[8] = "....MEOW....";
    }
    
    if (code == "STENMURZ")
    {
        _output[0] = "............";
        drawPuzzle = true;
    }
    
    if (global.arcadeCabinetMode && code == "TGGLCNFG")
    {
        global.arcadeCabinetConfig = !global.arcadeCabinetConfig;
        
        if (global.arcadeCabinetConfig)
            _output[0] = scrStringManual("term_arcade_mode_config_on", 0);
        else
            _output[0] = scrStringManual("term_arcade_mode_config_off", 0);
    }
    
    return _output;
}
