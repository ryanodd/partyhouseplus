var xv = camera_get_view_x(view_get_camera(0));
var yv = camera_get_view_y(view_get_camera(0));

if (blackScreen)
{
    draw_clear_alpha(c_black, 1);
    exit;
}

if (blackBars > 0)
{
    var bbar = floor(blackBars) * 8;
    draw_rectangle_color(xv, yv, xv + 384, (yv + bbar) - 1, c_black, c_black, c_black, c_black, 0);
    draw_rectangle_color(xv, (yv + 216) - bbar, xv + 384, yv + 216, c_black, c_black, c_black, c_black, 0);
}

if (state == STATE_STAGE_START)
{
    scrSetFont(global.fontTall);
    draw_text_ce(xv + 192, yv + 64, stageText[global.g31_level][0], 1);
    draw_text_ce(xv + 192, yv + 64 + 16, stageText[global.g31_level][1], 1);
    scrSetFont(global.fontDefault);
}

if (state == STATE_STAGE_END)
{
    if (tLevelEnd >= 60 && global.g31_level < 4)
    {
        scrSetFont(global.fontTall);
        draw_text_ce(xv + 192, yv + 64, stageText[global.g31_level][0], 1);
        draw_text_ce(xv + 192, yv + 64 + 16, scrString("clear"), 1);
        scrSetFont(global.fontDefault);
    }
    
    if (tLevelEnd >= 270)
        draw_clear_alpha(c_black, 1);
}
else if (state == STATE_MAP_SCREEN)
{
    draw_clear_alpha(c_black, 1);
    draw_sprite(bg31_ElfazarMap, 0, xv, yv);
    draw_sprite_ext(s31_MapIcons, 0, xv + 176 + 8, yv + 112 + 8, mapWalk, 1, 0, c_white, 1);
    
    if (global.numPlayers == 2)
        draw_sprite_ext(s31_MapIcons, 1, xv + 160 + 8, yv + 112 + 8, mapWalk, 1, 0, c_white, 1);
    
    var yMap = 112 + (global.g31_level * 32) + (mapOffset * 16);
    
    for (var i = 0; i < 9; i++)
    {
        var ii = floor(i * 0.5);
        var iMap = yMap - (16 * i);
        
        if (iMap < 80)
            break;
        else if (iMap > 144)
            continue;
        
        if ((i % 2) == 0)
        {
            var mapNode;
            
            if (ii >= global.g31_level)
                mapNode = 0;
            else
                mapNode = 1;
            
            draw_sprite(s31_MapIcons, 2 + mapNode, xv + 192 + 8, yv + iMap + 8);
            draw_sprite(s31_MapIcons, 5 + ii, xv + 208 + 8, yv + iMap + 8);
        }
        else
        {
            draw_sprite(s31_MapIcons, 4, xv + 192 + 8, yv + iMap + 8);
        }
    }
    
    var strDeath = string_format(global.g31_deathcount, 2, 0);
    strDeath = string_replace(strDeath, " ", "0");
    draw_sprite(s31_MapIcons, 10, (xv + 384) - 32, (yv + 216) - 16);
    draw_text((xv + 384) - 24, (yv + 216) - 16, strDeath);
}
else if (state == STATE_MINIGAME_MENU)
{
    draw_sprite(bg31_ElfazarMg, 0, xv, yv);
    
    for (var i = 0; i < 5; i++)
    {
        if (i == textLine)
        {
            for (var j = 0; j < textCount; j++)
                draw_text(xv + 24 + (8 * j), yv + 48 + (8 * i), string_char_at(mgText[i], j + 1));
        }
        else if (i < textLine)
        {
            draw_text(xv + 24, yv + 48 + (8 * i), mgText[i]);
        }
    }
    
    if (subState == 1)
    {
        scrStringDraw(xv + 40, yv + 96, "mg_yes");
        scrStringDraw(xv + 88, yv + 96, "mg_no");
        draw_sprite(s31_Pointer, floor(tPointer * 0.1), xv + 32 + (mgSelect * 48), yv + 96);
    }
    else if (subState == 2)
    {
        if ((t % 6) > 2)
        {
            if (mgSelect == 0)
                scrStringDraw(xv + 40, yv + 96, "mg_yes");
            else
                scrStringDraw(xv + 88, yv + 96, "mg_no");
            
            draw_sprite(s31_Pointer, 0, xv + 32 + (mgSelect * 48), yv + 96);
        }
    }
    
    draw_sprite(s31_Check, 0, xv + 48, yv + 128);
    draw_sprite(s31_Check, 1, xv + 48, yv + 160);
    draw_sprite(s31_Check, 1, xv + 48, yv + 176);
    draw_sprite(s31_mgCoin, 0, xv + 80, yv + 128);
    draw_sprite(s31_mgLips, 1, xv + 72, yv + 160);
    draw_sprite(s31_mgUfo, 0, xv + 72, yv + 176);
    draw_sprite(s31_TicketSmall, 0, (xv + 384) - 48, (yv + 216) - 24);
    draw_text((xv + 384) - 32, (yv + 216) - 16, "X" + string(global.g31_ticket));
}

if (state == STATE_GAMEPLAY || state == STATE_STAGE_START || state == STATE_STAGE_END || state == STATE_GAME_OVER)
{
    for (var i = 0; i < 2; i++)
    {
        var _xHud = xv + (336 * i);
        var _yHud = yv;
        var _wHud = 48;
        var _hHud = 216;
        var _2PHudPassive = global.numPlayers == 1 && i == 1;
        draw_rectangle_color(_xHud, _yHud, (_xHud + _wHud) - 1, _yHud + _hHud, c_black, c_black, c_black, c_black, 0);
        var _img = (3 * i) + pic[i];
        
        if (_2PHudPassive)
            _img = 6;
        
        draw_sprite(s31_HudPortrait, _img, _xHud + 8, _yHud + 16);
        
        for (var j = 0; j < playerLifeMax[i]; j++)
        {
            _img = 2 * i;
            
            if (playerLife[i] > j)
                _img++;
            
            if (j == 0 && playerLife[i] == 1 && tBlink < 5)
                continue;
            
            var _x = _xHud + 12 + (8 * j);
            
            if (playerLifeMax[i] == 4)
                _x -= 4;
            
            draw_sprite(s31_HudLife, _img, _x, _yHud + 48);
        }
        
        var _fullDeckFlicker = cardCount[i] == 3 && cardPower[i] != UnknownEnum.Value_5 && cardTime[i] > 9 && global.halfTime;
        
        if (!_fullDeckFlicker)
        {
            for (var j = 0; j < 3; j++)
            {
                _img = cardSlot[i][j];
                
                if (i == 1 && _img == UnknownEnum.Value_5)
                    _img = 6;
                
                draw_sprite(s31_HudCard, _img, _xHud + 12, _yHud + 80 + (32 * j));
            }
        }
        
        draw_sprite(s31_HudLife2, i, _xHud + 8, _yHud + 192);
        
        if (!_2PHudPassive)
        {
            var stringLife = "X" + string(max(global.g31_life[i], 0));
            draw_text(_xHud + 24, _yHud + 200, stringLife);
        }
    }
    
    if ((tTicket % 10) > 3)
    {
        for (var i = 0; i < global.g31_ticket; i++)
            draw_sprite(s31_TicketSmall, 0, (xv + 320) - (16 * i), yv + 200);
    }
}

if (state == STATE_GAME_OVER)
{
    if (subState == 1)
    {
        scrSetFont(global.fontTall);
        scrStringDrawCE(xv + 192, yv + 96, "game_over", 4);
        scrSetFont(global.fontDefault);
    }
}

if (state == STATE_INTRO)
{
    draw_clear_alpha(c_black, 1);
    
    if (step > 0)
        draw_sprite(s31_CutsIntro, ((cutsImg * 2) + step) - 1, xv + 96, yv + 16);
    
    for (var i = 0; i < 2; i++)
    {
        var text = "";
        
        if (i == textLine)
        {
            for (var j = 0; j < textCount; j++)
            {
                var _x = xv + 24 + (8 * j);
                text = text + string_char_at(cutsText[(cutsImg * 2) + i], j + 1);
            }
            
            var _y = ((yv + 184) - 8) + (16 * i);
            draw_text_ce(xv + 192, _y, text, 1);
        }
        else if (i < textLine)
        {
            text = cutsText[(cutsImg * 2) + i];
            draw_text_ce(xv + 192, ((yv + 184) - 8) + (16 * i), text, 1);
        }
    }
}

if (state == STATE_ENDING)
{
    if (subState < 3)
    {
        draw_clear_alpha(c_black, 1);
        
        for (var i = 0; i < array_length(endText[endType]); i++)
        {
            if (i == textLine)
            {
                for (var j = 0; j < textCount; j++)
                    draw_text(xv + 24 + (8 * j), yv + 32 + (8 * i), string_char_at(endText[endType][i], j + 1));
            }
            else if (i < textLine)
            {
                draw_text(xv + 24, yv + 32 + (8 * i), endText[endType][i]);
            }
        }
        
        if (textLine > 3)
        {
            var ii = min(floor((textLine - 4) / 4), 2);
            draw_sprite(endImg[endType], ii, xv + 256, yv);
        }
    }
    else
    {
        draw_sprite(endImg[endType], 2, xv + 256, yv);
    }
}

if ((floor(metaTrigger / 12) % 2) == 1)
{
    scrSetFont(global.fontTall);
    draw_text_ce(xv + 192, yv + 80, scrStringManual("game_meta_message_31", 0), 2);
    scrSetFont(global.fontDefault);
}

enum UnknownEnum
{
    Value_5 = 5
}
