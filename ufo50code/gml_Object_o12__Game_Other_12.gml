scrGetInput(0);
var _mxPre = mx;
var _myPre = my;

if (global.language == global.LANG_JAPANESE)
{
    var _sel = 0;
    
    if (pressLeft)
        mx--;
    else if (pressRight)
        mx++;
    else if (pressUp)
        my--;
    else if (pressDown)
        my++;
    
    mx = scrWrap(mx, 12);
    my = scrWrap(my, 6);
    _sel = mx + (my * 12);
    
    if (_sel == 65)
    {
        if (pressLeft)
        {
            mx = 4;
            my = 5;
            _sel = 64;
        }
        else if (pressRight)
        {
            mx = 8;
            my = 5;
            _sel = 68;
        }
        else if (pressUp)
        {
            mx = 5;
            my = 4;
            _sel = 55;
        }
        else if (pressDown)
        {
            mx = 5;
            my = 0;
            _sel = 5;
        }
    }
    else if (_sel == 66)
    {
        if (pressLeft)
        {
            mx = 4;
            my = 5;
            _sel = 64;
        }
        else if (pressRight)
        {
            mx = 8;
            my = 5;
            _sel = 68;
        }
        else if (pressUp)
        {
            mx = 6;
            my = 4;
            _sel = 56;
        }
        else if (pressDown)
        {
            mx = 6;
            my = 0;
            _sel = 6;
        }
    }
    else if (_sel == 67)
    {
        if (pressLeft)
        {
            mx = 4;
            my = 5;
            _sel = 64;
        }
        else if (pressRight)
        {
            mx = 8;
            my = 5;
            _sel = 68;
        }
        else if (pressUp)
        {
            mx = 7;
            my = 4;
            _sel = 57;
        }
        else if (pressDown)
        {
            mx = 7;
            my = 0;
            _sel = 7;
        }
    }
    else if (_sel == 69)
    {
        if (pressLeft)
        {
            mx = 8;
            my = 5;
            _sel = 68;
        }
        else if (pressRight)
        {
            mx = 10;
            my = 5;
            _sel = 70;
        }
        else if (pressUp)
        {
            mx = 9;
            my = 4;
            _sel = 59;
        }
        else if (pressDown)
        {
            mx = 9;
            my = 0;
            _sel = 9;
        }
    }
    
    if (mx != _mxPre || my != _myPre)
        scrSfx(soundNameEntryNavi, 30);
    
    if (fire2pressed)
    {
        var _player = party[currPlayer];
        var _chr = " ";
        
        while (string_length(_player.name) < 5)
            _player.name += " ";
        
        if (_sel < 63 && currNameChar < 5)
        {
            scrSfx(soundNameEntryNext, 50);
            _player.name = string_delete(_player.name, currNameChar + 1, 1);
            
            if (nameEntryKatakana)
                _chr = global.katakana_lut[_sel];
            else
                _chr = global.hiragana_lut[_sel];
            
            _player.name = string_insert(_chr, _player.name, currNameChar + 1);
            nameEntryLastChar = _chr;
            nameEntryLastPosition = currNameChar;
            currNameChar++;
            
            if (currNameChar == 5)
            {
                with (o12_NameChar)
                    visible = false;
            }
        }
        else if (_sel == 63 || _sel == 64)
        {
            var _newChr = "";
            
            if (nameEntryLastPosition != -1)
            {
                if (_sel == 63)
                    _newChr = get_dakuten(nameEntryLastChar);
                else
                    _newChr = get_handakuten(nameEntryLastChar);
            }
            
            if (_newChr == "")
            {
                scrSfx(soundMenuNope, 50);
            }
            else
            {
                nameEntryLastChar = _newChr;
                _player.name = string_delete(_player.name, nameEntryLastPosition + 1, 1);
                _player.name = string_insert(_newChr, _player.name, nameEntryLastPosition + 1);
            }
        }
        else if (_sel == 68)
        {
            nameEntryKatakana = !nameEntryKatakana;
        }
        else if (_sel == 70)
        {
            if (currNameChar > 0)
            {
                scrSfx(soundNameEntryBack, 50);
                
                with (o12_NameChar)
                    visible = true;
                
                currNameChar--;
            }
        }
        else if (_sel == 71)
        {
            scrSfx(soundNameEntryEnd, 60);
            
            for (currNameChar = 5; string_char_at(_player.name, currNameChar) == " " && currNameChar > 0; currNameChar--)
                _player.name = string_delete(_player.name, currNameChar, 1);
            
            with (o12_NameChar)
                visible = true;
            
            nameEntryLastChar = "";
            nameEntryLastPosition = -1;
            currNameChar = 0;
            currPlayer++;
            mx = 0;
            my = 0;
            n = 1;
            
            if (currPlayer > 3 || party[currPlayer] == -4)
            {
                state = 0;
                scrDrawTextBoxOpenedSplit(scrString("npc_zad_06"));
                
                with (o12_mapNPC)
                {
                    if (specialID == 101)
                    {
                        scr12_TeethGet(200, true);
                        kill = true;
                        o12__Game.storyZad = 1;
                    }
                }
                
                with (o12_NameChar)
                    instance_destroy();
            }
        }
    }
    else if (fire1pressed)
    {
        if (currNameChar > 0)
        {
            scrSfx(soundNameEntryBack, 50);
            
            with (o12_NameChar)
                visible = true;
            
            currNameChar--;
        }
    }
}
else
{
    if (pressLeft)
        mx--;
    else if (pressRight)
        mx++;
    else if (pressUp)
        my--;
    else if (pressDown)
        my++;
    
    mx = scrWrap(mx, 8);
    my = scrWrap(my, 5);
    
    if (mx != _mxPre || my != _myPre)
        scrSfx(soundNameEntryNavi, 30);
    
    if (fire2pressed)
    {
        var _sel = mx + (my * 8);
        var _player = party[currPlayer];
        var _chr = " ";
        
        while (string_length(_player.name) < 5)
            _player.name += " ";
        
        if (_sel < 38)
        {
            scrSfx(soundNameEntryNext, 50);
            _player.name = string_delete(_player.name, currNameChar + 1, 1);
            
            if (_sel < 26)
                _chr = chr(65 + _sel);
            else if (_sel < 36)
                _chr = chr(22 + _sel);
            else if (_sel == 36)
                _chr = "!";
            else if (_sel == 37)
                _chr = " ";
            
            _player.name = string_insert(_chr, _player.name, currNameChar + 1);
            currNameChar++;
            
            if (currNameChar > 4)
                currNameChar = 0;
        }
        else if (_sel == 38)
        {
            scrSfx(soundNameEntryBack, 50);
            currNameChar--;
            
            if (currNameChar < 0)
                currNameChar = 4;
        }
        else if (_sel == 39)
        {
            scrSfx(soundNameEntryEnd, 60);
            
            for (currNameChar = 5; string_char_at(_player.name, currNameChar) == " " && currNameChar > 0; currNameChar--)
                _player.name = string_delete(_player.name, currNameChar, 1);
            
            currNameChar = 0;
            currPlayer++;
            mx = 0;
            my = 0;
            n = 1;
            
            if (currPlayer > 3 || party[currPlayer] == -4)
            {
                state = 0;
                scrDrawTextBoxOpenedSplit(scrString("npc_zad_06"));
                
                with (o12_mapNPC)
                {
                    if (specialID == 101)
                    {
                        scr12_TeethGet(200, true);
                        kill = true;
                        o12__Game.storyZad = 1;
                    }
                }
                
                with (o12_NameChar)
                    instance_destroy();
            }
        }
    }
    else if (fire1pressed)
    {
        scrSfx(soundNameEntryBack, 50);
        currNameChar--;
        
        if (currNameChar < 0)
            currNameChar = 4;
    }
}
