draw_set_color(c_white);
scrSetFont(global.fontDefault);
var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (state == STATE_GAME_INTRO)
{
    scrFillScreen(0);
    draw_sprite(s29_CutIntro, introImage, 120, 24);
    
    if (subState <= 4)
    {
        draw_set_color(c_white);
        draw_text_ext(120, 136, scrMessageWrite(2), 16, 144);
    }
    else if (subState >= 6)
    {
        draw_set_color(global.palette[2]);
        draw_text(introX, 160, scrMessageWrite(2));
    }
    
    if (textMessagePos >= textMessageLength)
    {
        draw_set_color(c_white);
        
        if (subState == 6)
            scrDrawTextInput(192, 176, scrStringVal("press_x", "[1]"), 0, 0, true);
        
        if (subState == 7)
            scrDrawTextInput(192, 176, scrStringVal("hold_x", "{U} + [1]"), 0, 0, true);
        
        if (subState == 8)
            scrDrawTextInput(192, 176, scrStringVal("hold_x", "{D} + [1]"), 0, 0, true);
    }
    
    if (subState <= 4 && textMessagePos >= textMessageLength && flicker8)
        draw_sprite(s29_Next, 0, 256, 204);
}

if (state == STATE_GAME_ENDING)
{
    scrFillScreen(0);
    draw_sprite(s29_CutEnding, endImage, 120, 24);
    draw_set_color(c_white);
    draw_text_ext(120, 136, scrMessageWrite(2), 16, 144);
    
    if (subState < 4 && textMessagePos >= textMessageLength && flicker8)
        draw_sprite(s29_Next, 0, 256, 204);
    
    if (subState == 4)
    {
        draw_set_color(c_white);
        scrStringDrawCenterAltExt(192, 72, "final_life_count", 0, 0, 3);
        draw_sprite(s29_Player, 0, 172, 108);
        draw_text(184, 104, "X " + string(myLives + 1));
        
        if ((myLives + 1) >= CHERRY_GOAL && (floor(stateTimer++ / 16) % 2) == 0)
            scrStringDrawCE(192, 184, "truly_heroic", 4);
    }
}

if (state == STATE_MIDDLE_SCENE)
{
    scrFillScreen(0);
    draw_sprite(s29_CutMiddle, 0, 120, 24);
    draw_set_color(c_white);
    draw_text_ext(120, 136, scrMessageWrite(2), 16, 144);
    
    if (textMessagePos >= textMessageLength && flicker8)
        draw_sprite(s29_Next, 0, 256, 204);
}

if (state == STATE_CREDITS)
    scrFillScreen(0);

if (state == STATE_LEVEL_INTRO)
{
    scrFillScreen(0);
    var levelName;
    
    if (lvl >= 1 && lvl <= 4)
        levelName = scrStringExt("world_1", 0, 0, 4);
    else if (lvl >= 5 && lvl <= 7)
        levelName = scrStringExt("world_2", 0, 0, 4);
    else if (lvl >= 8 && lvl <= 9)
        levelName = scrStringExt("world_3", 0, 0, 4);
    else if (lvl >= 10)
        levelName = scrStringExt("world_4", 0, 0, 4);
    else
        levelName = "";
    
    var levelNum;
    
    if (lvl == 1)
        levelNum = "1-A";
    else if (lvl == 3)
        levelNum = "1-B";
    else if (lvl == 4)
        levelNum = "1-C";
    else if (lvl == 5)
        levelNum = "2-A";
    else if (lvl == 6)
        levelNum = "2-B";
    else if (lvl == 7)
        levelNum = "2-C";
    else if (lvl == 8)
        levelNum = "3-A";
    else if (lvl == 9)
        levelNum = "3-B";
    else if (lvl == 10)
        levelNum = "4-A";
    else if (lvl == 11)
        levelNum = "4-B";
    else
        levelNum = "??";
    
    draw_set_color(c_white);
    scrSetFont(global.fontTall);
    scrDrawTextCentered(levelName, 0, 56, 8, 384);
    scrSetFont(global.fontDefault);
    scrDrawTextCentered(string_even(scrString("level") + " " + levelNum, 3), 0, 72, 8, 384);
    draw_sprite(s29_Player, 0, 172, 108);
    draw_text(184, 104, "X " + string(myLives + 1));
    
    if (subState >= 2 && flicker8)
    {
        draw_set_color(c_white);
        scrStringDrawCenterAltExt(192, 144, "get_ready", 0, 0, 4);
    }
}

if (state == STATE_LEVEL_GEN)
    scrFillScreen(0);

if (state == STATE_LEVEL_PLAY || state == STATE_LEVEL_COMPLETE || state == STATE_GAME_OVER || state == STATE_RESPAWN)
{
    if (instance_exists(o29_Player))
    {
        if (o29_Player.inWater)
        {
            draw_sprite(s29_HUD, 1, _xview + 344, _yview);
            
            for (var i = 0; i < (oxygen / 18); i += 1)
            {
                draw_sprite(s29_HUD, 2, _xview + 348 + (4 * i), _yview + 18);
                
                if (flicker8 && i == floor(oxygen / 18))
                {
                    draw_set_color(c_white);
                    draw_rectangle(_xview + 348 + (4 * i), _yview + 18, _xview + 351 + (4 * i), _yview + 21, 0);
                }
            }
        }
        else if (o29_Player.onFire)
        {
            draw_sprite(s29_HUD, 1, _xview + 344, _yview);
            
            for (var i = 0; i < (o29_Player.burnCounter / 25); i += 1)
            {
                draw_sprite(s29_HUD, 4, _xview + 348 + (4 * i), _yview + 18);
                
                if (flicker8 && i == floor(o29_Player.burnCounter / 25))
                {
                    draw_set_color(c_white);
                    draw_rectangle(_xview + 348 + (4 * i), _yview + 18, _xview + 351 + (4 * i), _yview + 21, 0);
                }
            }
        }
        else if (o29_Player.plantDisease)
        {
            draw_sprite(s29_HUD, 1, _xview + 344, _yview);
            
            for (var i = 0; i < (o29_Player.plantCounter / 25); i += 1)
            {
                draw_sprite(s29_HUD, 3, _xview + 348 + (4 * i), _yview + 18);
                
                if (flicker8 && i == floor(o29_Player.plantCounter / 25))
                {
                    draw_set_color(c_white);
                    draw_rectangle(_xview + 348 + (4 * i), _yview + 18, _xview + 351 + (4 * i), _yview + 21, 0);
                }
            }
        }
        else
        {
            draw_sprite(s29_HUD, 0, _xview + 344, _yview);
        }
    }
    else
    {
        draw_sprite(s29_HUD, 0, _xview + 344, _yview);
    }
    
    draw_set_color(global.palette[2]);
    
    if (hasSpawned)
        _displayLives = myLives + 1;
    else
        _displayLives = myLives;
    
    if (_displayLives < 10)
        draw_text(_xview + 352, _yview + 8, "00" + string(_displayLives));
    else if (_displayLives < 100)
        draw_text(_xview + 352, _yview + 8, "0" + string(_displayLives));
    else
        draw_text(_xview + 352, _yview + 8, string(_displayLives));
    
    if (numPlayers == 2 && playerIndicatorTimer > 0 && playerIndicator <= 2)
    {
        playerIndicatorTimer--;
        
        if ((floor(playerIndicatorTimer / 24) % 2) == 0)
        {
            with (o29_PlayerParachute)
            {
                scrFontDefault();
                draw_text(x - 8, y - 24, scrString("p" + string(other.currPlayer + 1)));
            }
            
            with (o29_Player)
            {
                scrFontDefault();
                draw_text(x - 8, y - 24, scrString("p" + string(other.currPlayer + 1)));
            }
        }
    }
    
    if (holdToQuitMessage)
    {
        scrFontDefault();
        var _str = scrStringVal("hold_to_quit", "[1]");
        scrDrawTextInput(_xview + 192, _yview + 200, _str, 0, 0, true);
    }
}

if (state == STATE_GAME_OVER)
{
    draw_set_color(c_white);
    
    if (!metaTrigger)
        scrStringDrawCenterAltExt(_xview + 192, _yview + 96, "game_over", 0, 0, 4);
    else
        draw_text_ce(_xview + 192, _yview + 96, scrStringManual("game_meta_message_29", 0), 4);
}

if (state == STATE_LEVEL_COMPLETE)
{
    draw_set_color(c_white);
    scrStringDrawCE(_xview + 192, _yview + 88, "level_complete", 4);
    draw_text_ce(_xview + 192, _yview + 104, scrStringVal("with_x_lives", myLives + 1), 3);
}

if (state == STATE_LEVEL_SELECT)
{
    scrFillScreen(0);
    draw_set_color(c_white);
    scrSetFont(global.fontDefault);
    _levelX = 88;
    _lifeX = 208;
    draw_text(_xview + _levelX, _yview + 56, scrString("level"));
    draw_set_halign(fa_right);
    draw_text(_xview + _lifeX, _yview + 56, scrString("best"));
    draw_text(_xview + _lifeX, _yview + 72, string(NUM_START_LIVES));
    draw_set_halign(fa_left);
    lvlY = lvl;
    
    if (lvlY >= 2)
        lvlY--;
    
    if (flicker8)
        draw_sprite(s29_Selector, 0, (_xview + _levelX) - 16, _yview + 72 + (lvlY * 8));
    
    for (var i = 1; i <= 10; i++)
    {
        draw_set_color(c_white);
        var _actualLevel = i;
        
        if (_actualLevel >= 2)
            _actualLevel++;
        
        if (_actualLevel > highestLevel[global.numPlayers])
            draw_set_color(global.palette[16]);
        
        if (_actualLevel == highestLevel[global.numPlayers] && (floor(lvlUnlockTimer / 12) % 2) == 1)
            draw_set_color(global.palette[16]);
        
        var levelNum;
        
        if (_actualLevel == 1)
            levelNum = "1-A";
        else if (_actualLevel == 3)
            levelNum = "1-B";
        else if (_actualLevel == 4)
            levelNum = "1-C";
        else if (_actualLevel == 5)
            levelNum = "2-A";
        else if (_actualLevel == 6)
            levelNum = "2-B";
        else if (_actualLevel == 7)
            levelNum = "2-C";
        else if (_actualLevel == 8)
            levelNum = "3-A";
        else if (_actualLevel == 9)
            levelNum = "3-B";
        else if (_actualLevel == 10)
            levelNum = "4-A";
        else if (_actualLevel == 11)
            levelNum = "4-B";
        
        draw_text(_xview + _levelX, _yview + 72 + (8 * i), string(levelNum));
        draw_set_halign(fa_right);
        var _recordLevel = i + 2;
        
        if (_recordLevel >= newLifeRecordLvl && (floor(newLifeRecordTimer / 12) % 2) == 1)
            draw_set_color(global.palette[16]);
        
        if (_recordLevel <= 11)
        {
            var _score;
            
            if (bestScores[global.numPlayers][_recordLevel] == 0)
                _score = "-";
            else
                _score = string(bestScores[global.numPlayers][_recordLevel]);
            
            draw_text(_xview + _lifeX, _yview + 72 + (8 * i), _score);
            
            if (lvlY == i && bestScores[global.numPlayers][_recordLevel] != 0)
            {
                draw_set_halign(fa_left);
                draw_set_color(global.palette[19]);
                var _delta;
                
                if (_actualLevel == 1)
                    _delta = bestScores[numPlayers][3] - NUM_START_LIVES;
                else
                    _delta = bestScores[numPlayers][_actualLevel + 1] - bestScores[numPlayers][_actualLevel];
                
                if (_delta < 0)
                    _delta = "-" + string(abs(_delta));
                else
                    _delta = "+" + string(_delta);
                
                draw_text(_xview + _lifeX + 8, _yview + 72 + (8 * i), _delta);
                draw_set_halign(fa_right);
                draw_set_color(c_white);
            }
        }
        else
        {
            var _score;
            
            if (finalLives[numPlayers] == 0)
                _score = "-";
            else
                _score = string(finalLives[numPlayers] + 1);
            
            draw_text(_xview + _lifeX, _yview + 72 + (8 * i), _score);
            
            if (lvlY == i && finalLives[numPlayers] != 0)
            {
                draw_set_halign(fa_left);
                draw_set_color(global.palette[19]);
                var _delta = (finalLives[numPlayers] + 1) - bestScores[numPlayers][11];
                
                if (_delta < 0)
                    _delta = "-" + string(abs(_delta));
                else
                    _delta = "+" + string(_delta);
                
                draw_text(_xview + _lifeX + 8, _yview + 72 + (8 * i), _delta);
                draw_set_halign(fa_right);
                draw_set_color(c_white);
            }
        }
        
        draw_set_halign(fa_left);
    }
    
    if (newLifeRecordTimer && !lvlUnlockTimer)
    {
        draw_set_color(c_white);
        var _str = scrStringSplit("new_life_record_set", 26, 3);
        draw_text_ce(144, 192, _str[0], 2);
        draw_text_ce(144, 200, _str[1], 2);
        draw_text_ce(144, 200, _str[2], 2);
    }
    
    if (lvlUnlockTimer)
    {
        draw_set_color(c_white);
        var _str = scrStringSplit("new_level_unlock", 26, 3);
        draw_text_ce(144, 192, _str[0], 2);
        draw_text_ce(144, 200, _str[1], 2);
        draw_text_ce(144, 200, _str[2], 2);
    }
    
    draw_sprite(s29_Map, 0, _xview + 256, _yview + 16);
    var _lvlAdjusted = lvl - 1;
    
    if (_lvlAdjusted >= 2)
        _lvlAdjusted -= 1;
    
    if (flicker8)
        draw_sprite(s29_MapPath, _lvlAdjusted * 2, _xview + 256, _yview + 16);
    else
        draw_sprite(s29_MapPath, (_lvlAdjusted * 2) + 1, _xview + 256, _yview + 16);
}
