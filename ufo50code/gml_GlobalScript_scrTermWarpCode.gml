function scrTermWarpCode(arg0)
{
    var code = arg0;
    var _cmd = string_copy(code, 1, 4);
    var _param = string_copy(code, 5, 4);
    
    if (_cmd == scrStringTermCmd("term_cmd_exec"))
    {
        for (var i = 1; i <= global.NUM_GAMES; i++)
        {
            var _gameID = global.mGameID[i];
            var _internalName = scrStringManual("game_internal_name_" + string(_gameID), 0);
            
            if (_param == _internalName)
            {
                global.cheatID = 0;
                global.cheatedBypassTitle = false;
                global.cheatedNumPlayers = 1;
                return _gameID;
            }
        }
        
        if (_param == "0000" || _param == scrStringManual("game_internal_name_0", 0))
            return 52;
        
        var _num = string_digits(_param);
        
        if (_num != "")
            _num = floor(real(_num));
        else
            _num = 0;
        
        if (_param == "RAND")
            _num = rand(1, 51);
        
        if (_num < 1)
        {
            if (code == scrString("game_cheat_3_2") || code == scrString("game_cheat_35_3") || code == scrString("game_cheat_49_3"))
            {
            }
            else
            {
                return -1;
            }
        }
        else if (_num >= 1 && _num <= global.NUM_GAMES)
        {
            if (!room_exists(global.mGameRoom[_num]))
                return 0;
            
            var _gameID = global.mGameID[_num];
            global.cheatID = 0;
            global.cheatedBypassTitle = false;
            global.cheatedNumPlayers = 1;
            
            if (_num == 51)
                return -6;
            else
                return _gameID;
        }
        else if (_num == 229 || _num == 1986 || _num == 8377)
        {
            if (_num == 229)
                return -6;
            
            if (_num == 1986)
                return -6;
            
            if (_num == 8377)
                return -6;
        }
        else
        {
            return -1;
        }
    }
    
    if (code == scrStringCheat("game_cheat_1_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 1;
    }
    
    if (code == scrStringCheat("game_cheat_2_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 2;
    }
    
    if (code == scrStringCheat("game_cheat_3_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 3;
    }
    
    if (code == scrStringCheat("game_cheat_3_2"))
    {
        global.cheatID = 2;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 3;
    }
    
    if (code == scrStringCheat("game_cheat_4_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 4;
    }
    
    if (code == scrStringCheat("game_cheat_5_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 5;
    }
    
    if (code == scrStringCheat("game_cheat_5_2"))
    {
        global.cheatID = 2;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 5;
    }
    
    if (code == scrStringCheat("game_cheat_5_3"))
    {
        global.cheatID = 3;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 5;
    }
    
    if (code == scrStringCheat("game_cheat_5_4"))
    {
        global.cheatID = 4;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 5;
    }
    
    if (code == scrStringCheat("game_cheat_6_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 6;
    }
    
    if (code == scrStringCheat("game_cheat_7_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 7;
    }
    
    if (code == scrStringCheat("game_cheat_8_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 8;
    }
    
    if (code == scrStringCheat("game_cheat_9_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 9;
    }
    
    if (code == scrStringCheat("game_cheat_9_2"))
    {
        global.cheatID = 2;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 2;
        return 9;
    }
    
    if (code == scrStringCheat("game_cheat_9_3"))
    {
        global.cheatID = 3;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 9;
    }
    
    if (code == scrStringCheat("game_cheat_10_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 10;
    }
    
    if (code == scrStringCheat("game_cheat_10_2"))
    {
        global.cheatID = 2;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 10;
    }
    
    if (code == scrStringCheat("game_cheat_12_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 12;
    }
    
    if (code == scrStringCheat("game_cheat_13_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 13;
    }
    
    if (code == scrStringCheat("game_cheat_13_2"))
    {
        global.cheatID = 2;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 13;
    }
    
    if (code == scrStringCheat("game_cheat_14_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 3;
        return 14;
    }
    
    if (code == scrStringCheat("game_cheat_14_2"))
    {
        global.cheatID = 2;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 14;
    }
    
    if (code == scrStringCheat("game_cheat_14_3"))
    {
        global.cheatID = 3;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 3;
        return 14;
    }
    
    if (code == scrStringCheat("game_cheat_15_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 15;
    }
    
    if (code == scrStringCheat("game_cheat_16_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 16;
    }
    
    if (code == scrStringCheat("game_cheat_17_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 17;
    }
    
    if (code == scrStringCheat("game_cheat_18_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 18;
    }
    
    if (code == scrStringCheat("game_cheat_19_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 19;
    }
    
    if (code == scrStringCheat("game_cheat_20_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 20;
    }
    
    if (code == scrStringCheat("game_cheat_20_2"))
    {
        global.cheatID = 2;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 20;
    }
    
    if (code == scrStringCheat("game_cheat_20_3"))
    {
        global.cheatID = 3;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 20;
    }
    
    if (code == scrStringCheat("game_cheat_20_4"))
    {
        global.cheatID = 4;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 2;
        return 20;
    }
    
    if (code == scrStringCheat("game_cheat_20_5"))
    {
        global.cheatID = 5;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 20;
    }
    
    if (code == scrStringCheat("game_cheat_20_6"))
    {
        global.cheatID = 5;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 2;
        return 20;
    }
    
    if (code == scrStringCheat("game_cheat_21_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 21;
    }
    
    if (code == scrStringCheat("game_cheat_22_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 22;
    }
    
    if (code == scrStringCheat("game_cheat_23_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 23;
    }
    
    if (code == scrStringCheat("game_cheat_24_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 24;
    }
    
    if (code == scrStringCheat("game_cheat_25_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 25;
    }
    
    if (code == scrStringCheat("game_cheat_26_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 2;
        return 26;
    }
    
    if (code == scrStringCheat("game_cheat_26_2"))
    {
        global.cheatID = 2;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 2;
        return 26;
    }
    
    if (code == scrStringCheat("game_cheat_27_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 27;
    }
    
    if (code == scrStringCheat("game_cheat_28_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 28;
    }
    
    if (code == scrStringCheat("game_cheat_29_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 29;
    }
    
    if (code == scrStringCheat("game_cheat_29_2"))
    {
        global.cheatID = 2;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 29;
    }
    
    if (code == scrStringCheat("game_cheat_29_3"))
    {
        global.cheatID = 3;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 29;
    }
    
    if (code == scrStringCheat("game_cheat_29_4"))
    {
        global.cheatID = 4;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 29;
    }
    
    if (code == scrStringCheat("game_cheat_29_5"))
    {
        global.cheatID = 5;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 29;
    }
    
    if (code == scrStringCheat("game_cheat_30_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 30;
    }
    
    if (code == scrStringCheat("game_cheat_30_2"))
    {
        global.cheatID = 2;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 2;
        return 30;
    }
    
    if (code == scrStringCheat("game_cheat_31_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 31;
    }
    
    if (code == scrStringCheat("game_cheat_32_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 32;
    }
    
    if (code == scrStringCheat("game_cheat_32_2"))
    {
        global.cheatID = 2;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 32;
    }
    
    if (code == scrStringCheat("game_cheat_33_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 33;
    }
    
    if (code == scrStringCheat("game_cheat_33_2"))
    {
        global.cheatID = 2;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 33;
    }
    
    if (code == scrStringCheat("game_cheat_34_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 34;
    }
    
    if (code == scrStringCheat("game_cheat_35_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 35;
    }
    
    if (code == scrStringCheat("game_cheat_35_2"))
    {
        global.cheatID = 2;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 35;
    }
    
    if (code == scrStringCheat("game_cheat_35_3"))
    {
        global.cheatID = 3;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 35;
    }
    
    if (code == scrStringCheat("game_cheat_36_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 36;
    }
    
    if (code == scrStringCheat("game_cheat_36_2"))
    {
        global.cheatID = 2;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 36;
    }
    
    if (code == scrStringCheat("game_cheat_36_3"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 2;
        return 36;
    }
    
    if (code == scrStringCheat("game_cheat_36_4"))
    {
        global.cheatID = 2;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 2;
        return 36;
    }
    
    if (code == scrStringCheat("game_cheat_37_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 37;
    }
    
    if (code == scrStringCheat("game_cheat_38_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 38;
    }
    
    if (code == scrStringCheat("game_cheat_39_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 39;
    }
    
    if (code == scrStringCheat("game_cheat_41_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 41;
    }
    
    if (code == scrStringCheat("game_cheat_42_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 42;
    }
    
    if (code == scrStringCheat("game_cheat_43_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 43;
    }
    
    if (code == scrStringCheat("game_cheat_43_2"))
    {
        global.cheatID = 2;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 2;
        return 43;
    }
    
    if (code == scrStringCheat("game_cheat_43_3"))
    {
        global.cheatID = 3;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 43;
    }
    
    if (code == scrStringCheat("game_cheat_43_4"))
    {
        global.cheatID = 4;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 43;
    }
    
    if (code == scrStringCheat("game_cheat_43_5"))
    {
        global.cheatID = 5;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 2;
        return 43;
    }
    
    if (code == scrStringCheat("game_cheat_44_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 44;
    }
    
    if (code == scrStringCheat("game_cheat_45_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 45;
    }
    
    if (code == scrStringCheat("game_cheat_45_2"))
    {
        global.cheatID = 2;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 45;
    }
    
    if (code == scrStringCheat("game_cheat_45_3"))
    {
        global.cheatID = 3;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 45;
    }
    
    if (code == scrStringCheat("game_cheat_46_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 46;
    }
    
    if (code == scrStringCheat("game_cheat_47_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 47;
    }
    
    if (code == scrStringCheat("game_cheat_47_2"))
    {
        global.cheatID = 2;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 47;
    }
    
    if (code == scrStringCheat("game_cheat_48_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 48;
    }
    
    if (code == scrStringCheat("game_cheat_48_2"))
    {
        global.cheatID = 2;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 48;
    }
    
    if (code == scrStringCheat("game_cheat_49_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 49;
    }
    
    if (code == scrStringCheat("game_cheat_49_2"))
    {
        global.cheatID = 2;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 49;
    }
    
    if (code == scrStringCheat("game_cheat_49_3"))
    {
        global.cheatID = 3;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 49;
    }
    
    if (code == scrStringCheat("game_cheat_50_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 50;
    }
    
    if (code == scrStringCheat("game_cheat_51_1"))
    {
        global.cheatID = 1;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 51;
    }
    
    if (code == scrStringCheat("game_cheat_51_2"))
    {
        global.cheatID = 2;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 51;
    }
    
    if (code == scrStringCheat("game_cheat_51_3"))
    {
        global.cheatID = 3;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 51;
    }
    
    if (code == scrStringCheat("game_cheat_51_4"))
    {
        global.cheatID = 4;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 51;
    }
    
    if (code == string_copy(stenAnswer, 4, 8))
    {
        global.cheatID = 5;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        return 51;
    }
    
    return 0;
}
