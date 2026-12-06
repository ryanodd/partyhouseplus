if (!instance_exists(oGame))
    exit;

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (state == STATE_INTRO || (state == STATE_GAME_START && !oGame.fadeIn))
    draw_clear_alpha(c_black, 1);

if (state == -1 && instance_exists(o44_PlayerMap))
{
    if (!o44_PlayerMap.moving && o44_PlayerMap.wake)
    {
        scrSetFont(global.fontTall);
        scrDrawTextCentered(levelString[currLevel], _xview, _yview + 16, 8, 384);
        scrSetFont(global.fontDefault);
        
        if (level[currLevel] >= 1 && currLevel != 0 && currLevel != 11 && currLevel != 12 && instance_exists(o44_PlayerMap))
        {
            draw_sprite(s44_Resources, 0, o44_PlayerMap.x - 8, o44_PlayerMap.y - 24);
            draw_text(o44_PlayerMap.x, o44_PlayerMap.y - 24, string(hpMax - levelDamage[currLevel]));
        }
    }
}

if ((state > -1 && state < 100) || state == -3)
    draw_sprite(s44_HUD, 0, _xview, _yview);

if (state > -1 && state < 100)
{
    draw_sprite(s44_ResourcesBig, 0, _xview + 6, _yview + 6);
    scrDrawTextCenteredPoint(string(hp), _xview + 14, _yview + 24, 8);
    
    if ((tCantAfford % 10) < 5)
    {
        draw_sprite(s44_ResourcesBig, 1, _xview + 6, _yview + 38);
        scrDrawTextCenteredPoint(string(meatDisp), _xview + 14, _yview + 56, 8);
    }
    
    var waveDraw = string(min(wave, numWaves));
    scrSetFont(global.fontTall);
    scrDrawTextCenteredPoint(waveDraw, _xview + 14, _yview + 56 + 36, 8);
    scrSetFont(global.fontDefault);
    
    if (!dispWave)
    {
        for (var i = 0; i < 11; i++)
            dinoType[i] = 0;
        
        with (o44_Jungle)
        {
            if (active)
            {
                for (var i = 1; i < 5; i++)
                {
                    if (num == i)
                    {
                        for (var j = 0; j < numGroups; j++)
                        {
                            if (groupNum[j] > 0)
                                o44__Game.dinoType[groupType[j]]++;
                        }
                    }
                }
            }
        }
        
        var n = 0;
        
        for (var i = 0; i < 11; i++)
        {
            if (dinoType[i] > 0)
            {
                draw_sprite(s44_eDinosAll, i, _xview + 6, _yview + 56 + 64 + (8 * n));
                n++;
            }
        }
    }
    
    var xoff = 0;
    var yoff = 0;
    var xSpace = 18;
    
    if (instance_exists(o44_Player))
    {
        if (state > -1 && !o44_Player.attacking && o44_Player.canInteract)
        {
            with (o44_Player)
            {
                if (state == 1)
                {
                    var xb = xCursor;
                    var yb = yCursor;
                    
                    if (tCursorBlink > 12)
                        draw_sprite(s44_Cursor, 0, xb, yb);
                }
                else
                {
                    draw_sprite(s44_Cursor, 0, xCursor, yCursor);
                }
                
                if (other.substate == 0 && cursorAlert)
                    draw_sprite(s44_npcAlert, 0, xCursor, yCursor - 8);
            }
        }
        
        var n = 0;
        n = o44_Player.menuSelEnd;
        xoff = round((o44_Player.x - 8 - (n * 8)) / 16) * 16;
        xoff = clamp(xoff, _xview + 48, (_xview + 384) - 96);
        
        if (o44_Player.yCursor < (_yview + 80))
            yoff = o44_Player.yCursor + 32;
        else
            yoff = o44_Player.yCursor - 32;
        
        if (o44_Player.state == 1)
        {
            for (var i = 0; i <= o44_Player.menuSelEnd; i++)
            {
                var xoff2 = xoff + (xSpace * i);
                var yoff2 = yoff - 16;
                var item = o44_Player.menuItem[i];
                var itemSel = o44_Player.menuItem[o44_Player.menuSel];
                var str = menuTxt[itemSel];
                var itemVal = menuVal[itemSel];
                var col = 16777215;
                var _drawMeatIcon = false;
                
                if (itemSel == MENU_SELL)
                {
                    itemVal = o44_Player.itemSellValue;
                    _drawMeatIcon = true;
                    str = " +" + string(itemVal) + " " + str;
                    var obj = instance_position(o44_Player.xCursor + 8, o44_Player.yCursor + 8, o44__Tower);
                    
                    if (verify(obj))
                        str = " +" + string(itemVal) + " " + scrString("retire_text");
                }
                else
                {
                    if (itemVal > meat)
                        col = global.palette[6];
                    
                    if (itemVal != 0)
                    {
                        _drawMeatIcon = true;
                        str = " " + string(itemVal) + " " + str;
                    }
                }
                
                draw_rectangle_color(xoff, yoff2, xoff + (string_length(str) * 8), yoff2 + 8, c_black, c_black, c_black, c_black, false);
                
                if (_drawMeatIcon)
                    draw_sprite(s44_Resources, 1, xoff, yoff2);
                
                draw_text_color(xoff, yoff2, str, col, col, col, col, 1);
                draw_sprite(s44_Icons, menuImg[item], xoff2, yoff);
                
                if (o44_Player.menuSel == i)
                    draw_sprite(s44_Cursor, 0, xoff2, yoff);
            }
        }
    }
    
    if (substate == -1)
    {
        scrSetFont(global.fontTallBG);
        scrDrawTextCentered(scrString("game_over_text"), _xview + 32, (_yview + 108) - 12, 8, 352);
        scrSetFont(global.fontDefault);
        dispWave = false;
    }
    else if (substate == 100)
    {
        scrSetFont(global.fontTallBG);
        
        if (currLevel == 0 || currLevel == 11 || currLevel == 12)
            scrDrawTextCentered(scrString("lets_go_text"), _xview + 32, (_yview + 108) - 12, 8, 352);
        else
            scrDrawTextCentered(scrString("you_win_text"), _xview + 32, (_yview + 108) - 12, 8, 352);
        
        scrSetFont(global.fontDefault);
        dispWave = false;
    }
}

if (dispWave && hp > 0 && substate != -1 && substate != 100)
{
    scrDrawMenuBorder((_xview + 144) - 16, (_yview + 80) - 8, 160, 64);
    scrDrawTextCentered(levelString[currLevel], _xview + 32, (_yview + 108) - 20, 8, 352);
    scrSetFont(global.fontTall);
    
    if (wave < numWaves)
        scrDrawTextCenteredPoint(scrStringVal("wave_text", wave), _xview + 32 + 176, _yview + 108, 8);
    else
        scrDrawTextCenteredPoint(scrString("final_wave_text"), _xview + 32 + 176, _yview + 108, 8);
    
    scrSetFont(global.fontDefault);
}

if (godModeOn)
    draw_text(_xview + 32, _yview, "GOD");

if (debugDispOn)
    draw_text(_xview + 32, _yview + 8, string(group) + "/" + string(groupsTotal));
