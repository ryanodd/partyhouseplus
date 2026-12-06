if (state >= GAMESTATE_ENDING_1)
    draw_clear_alpha(c_black, 1);

if (state == GAMESTATE_INTRO)
{
    draw_sprite(s08_IntroBG, 0, 0, 0);
}
else if (state == GAMESTATE_RESULTS)
{
    var _c = 0;
    var _scoreTotal = 0;
    
    for (var i = 0; i < 20; i++)
        _scoreTotal += global.gv08_score[i];
    
    _scoreTotal += (global.gv08_lives * 100);
    var strTotal = string_format(_scoreTotal, 4, 0);
    strTotal = string_replace_all(strTotal, " ", "0");
    draw_text(136, 160, scrString("bonus"));
    draw_text(128, 168, scrString("100_x") + string(global.gv08_lives));
    scrSetFont(global.fontTall);
    draw_text(160, 16, scrString("results"));
    draw_text(144, 192, scrString("total") + strTotal);
    scrSetFont(global.fontDefault);
    var xdd = 16;
    var ydd = 48;
    
    for (var i = 0; i < 5; i++)
    {
        if (i >= 3)
        {
            xdd = 112;
            ydd = -120;
        }
        
        scrDrawMenuBorder(xdd, ydd + (56 * i), 88, 48);
        draw_rectangle_color(xdd + 8, ydd + (56 * i), (xdd + 80) - 1, (ydd + (56 * i) + 8) - 1, _c, _c, _c, _c, 0);
        draw_text(xdd + 16, ydd + (56 * i), stageText[i][0]);
        
        for (var j = 0; j < 4; j++)
        {
            var strScore = string_format(global.gv08_score[(i * 4) + j], 3, 0);
            strScore = string_replace_all(strScore, " ", "0");
            draw_text(xdd + 40, ydd + (56 * i) + (8 * j) + 8, strScore);
            
            if (global.gv08_score[(i * 4) + j] == 0 || global.gv08_score[(i * 4) + j] == 100)
                draw_sprite(s08_HUD_8x8, 2, xdd + 32, ydd + (56 * i) + (8 * j) + 8);
        }
    }
    
    var _img = 0;
    
    if (_scoreTotal >= 1500)
        _img = 1;
    
    draw_sprite(s08_EndPic, _img, 240, 56);
}

if (state >= GAMESTATE_ENDING_1)
    exit;

if (state == GAMESTATE_TRANSITION)
{
    for (var i = 0; i < sizTran; i += 16)
    {
        for (var j = 48; j < 224; j += 16)
        {
            draw_sprite(s08_Veil, 0, i, j);
            draw_sprite(s08_Veil, 0, 368 - i, j);
        }
    }
}

draw_sprite(bg08_UFO_VR_HUD, 0, 0, 0);

if (state == GAMESTATE_GAME_OVER)
{
    scrSetFont(global.fontTall);
    draw_text(160, 112, scrString("game_over"));
    scrSetFont(global.fontDefault);
}

if (debugPowerShot)
    draw_text(0, 56, "POWER SHOT ON");

if (state < GAMESTATE_BOSS_ACTIVE || state == GAMESTATE_TO_NEXT_STAGE || state >= GAMESTATE_DEAD)
{
    if (displayMetaMessage)
    {
        var _str = string_line_breaks(scrStringManual("game_meta_message_8", 0), 12, 4);
        draw_text(16, 8, _str[0]);
        draw_text(16, 16, _str[1]);
        draw_text(16, 24, _str[2]);
        draw_text(16, 32, _str[3]);
    }
    else
    {
        draw_text(16, 16, stageText[global.gv08_stage][0]);
        draw_text(24, 24, "*");
        draw_text(96, 24, "*");
        scrSetFont(global.fontTall);
        var _str = stageText[global.gv08_stage][1];
        draw_text(floor8(64 - (string_length(_str) * 4)), 24, _str);
        scrSetFont(global.fontDefault);
    }
}
else if (state == GAMESTATE_BOSS_ACTIVE || state == GAMESTATE_BOSS_POST)
{
    draw_text(16, 16, scrString("guardian"));
    draw_text(24, 24, "*");
    draw_text(96, 24, "*");
    scrSetFont(global.fontTall);
    var _str = stageText[global.gv08_stage][2];
    draw_text(floor8(64 - (string_length(_str) * 4)), 24, _str);
    scrSetFont(global.fontDefault);
}
else if (state == GAMESTATE_ISABELL_INTRO)
{
    for (var i = 0; i < (lineDialogue + 1); i++)
        draw_text(16, 8 + (8 * i), strDialogue[i]);
    
    if (stepDialogue < 12)
    {
        var _x = 16 + (8 * stepDialogue);
        var _y = 8 + (8 * lineDialogue);
        
        if ((t % 6) < 3)
            draw_sprite(s08_HUD_8x8, 3, _x, _y);
    }
}

if (displayOn)
{
    _wave = global.gv08_wave;
    
    switch (displayMode)
    {
        case DISPLAY_NOISE:
            for (var i = 0; i < 3; i++)
            {
                draw_sprite(s08_HUD_noise, scrIRandom(3), 136 + (16 * i), 8);
                draw_sprite(s08_HUD_noise, scrIRandom(3), 136 + (16 * i), 24);
            }
            
            break;
        
        case DISPLAY_WAVE_RESULTS_OK:
            draw_sprite(s08_Display, 0, 136, 8);
            break;
        
        case DISPLAY_WAVE_RESULTS_0:
            draw_sprite(s08_Display, 1, 136, 8);
            break;
        
        case DISPLAY_WAVE_RESULTS_100:
            draw_sprite(s08_Display, 2, 136, 8);
            break;
        
        case DISPLAY_WAVE_START:
            draw_sprite(s08_Display, 3 + _wave, 136, 8);
            break;
        
        case DISPLAY_ISABELL:
            draw_sprite(s08_HUD_Isabell, floor((t * 4) / 32), 136, 8);
            break;
        
        case DISPLAY_BONUS_START:
            draw_sprite(s08_Display, 7, 136, 8);
            
            for (var i = 0; i < bonusLevel; i++)
                draw_sprite(s08_HUD_8x8, 2, 138 + (12 * i), 32);
            
            break;
        
        case DISPLAY_BONUS_COUNTER:
            draw_sprite(s08_Display, 8 + (bPoints % 2), 136, 8);
            var strBPoints = string_format(bPoints, 2, 0);
            strBPoints = string_replace_all(strBPoints, " ", "0");
            scrSetFont(global.fontDigital);
            draw_text(147, 18, strBPoints);
            scrSetFont(global.fontDefault);
            break;
        
        case DISPLAY_BONUS_LOSE:
            if ((tWave % 16) < 8)
                draw_sprite(s08_Display, 10, 136, 8);
            
            break;
        
        case DISPLAY_BONUS_WIN:
            if ((tWave % 16) < 8)
                draw_sprite(s08_Display, 11, 136, 8);
            
            break;
        
        case DISPLAY_BOSS_HP:
            if (verify(bossSpawn))
            {
                var _hpOffset = 0;
                
                if (bossSpawn.object_index == o08_boss05)
                    _hpOffset = -100;
                
                var _hp = ((bossSpawn.life + _hpOffset) / bossSpawn.lifeMax) * 12;
                _hp = ceil(_hp);
                
                for (var i = 0; i < 12; i++)
                {
                    var _img = 0;
                    
                    if (_hp > i)
                        _img = 1;
                    
                    draw_sprite(s08_HUD_bossHP, _img, 136 + (4 * i), 16);
                }
            }
            else
            {
                for (var i = 0; i < 12; i++)
                    draw_sprite(s08_HUD_bossHP, 0, 136 + (4 * i), 16);
            }
            
            break;
    }
}

var _wave = global.gv08_wave;

with (o08_Ufo)
{
    for (var i = 0; i < life; i++)
        draw_sprite(s08_HUD_life, 0, 200 + (16 * i), 8);
}

draw_text(200, 24, scrString("cont") + strExtraLives);
var _waveScore = _wave;

if (state == GAMESTATE_WAVE_POST_2)
    _waveScore++;

_waveScore = min(_waveScore, 4);

if (_waveScore > 0)
{
    var _c = 0;
    draw_rectangle_color(272, 8, 295, 7 + (8 * _waveScore), _c, _c, _c, _c, false);
}

for (var i = 0; i < _waveScore; i++)
{
    var stringPoints = string_format(perScore[i], 3, 0);
    stringPoints = string_replace_all(stringPoints, " ", "0");
    var _y = 8 + (8 * i);
    draw_text(272, _y, stringPoints);
    
    if (stringPoints == "000" || stringPoints == "100")
        draw_sprite(s08_HUD_8x8, 2, 264, _y);
}

if (_wave < 4)
{
    var distDraw = floor((_wave * 8) + ((stepWave / 50) * 7));
    draw_sprite(s08_HUD_8x8, 0, 224 + (_wave * 8), 32);
    draw_sprite(s08_HUD_arrow, 0, 223 + distDraw, 32);
}
else
{
    draw_sprite(s08_HUD_8x8, 1, 256, 32);
}

if (radarState == RADAR_OPEN)
{
    if (instance_exists(oEnemy))
    {
        for (var i = 0; i < instance_number(oEnemy); i++)
        {
            var edCurr = instance_find(oEnemy, i);
            var xDraw = 320 + ((edCurr.x - 16) * 0.25);
            var yDraw = 8 + ((edCurr.y - 16) * 0.25);
            xDraw = scrQuantize(xDraw, 8);
            yDraw = scrQuantize(yDraw, 8);
            
            if (yDraw >= 8 && yDraw <= 32 && xDraw >= 320 && xDraw <= 360)
            {
                var _img = 5;
                
                if (edCurr.z == 0)
                    _img = 6;
                
                draw_sprite(s08_HUD_8x8, _img, xDraw, yDraw);
            }
        }
    }
    
    with (o08_Ufo)
    {
        if (state == 0)
        {
            var xDraw = 320 + (((x - 12) / 21) * 5);
            var yDraw = 8 + (((y - 12) / 13) * 3);
            xDraw = scrQuantize(xDraw, 8);
            yDraw = scrQuantize(yDraw, 8);
            draw_sprite(s08_HUD_8x8, 4, xDraw, yDraw);
        }
    }
}
else if (radarState == RADAR_OPENING || radarState == RADAR_CLOSING)
{
    draw_sprite(s08_HUD_gate, 0, 320, 8);
}
else if (radarState == RADAR_CLOSED)
{
    draw_sprite(s08_HUD_gate, 1, 320, 8);
}
