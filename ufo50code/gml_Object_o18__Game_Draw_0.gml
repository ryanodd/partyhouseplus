var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));
var cb = 0;

if (!verify(oGame))
    exit;

if (state == GAMESTATE_INTRO || state == GAMESTATE_GOTO_OVERWORLD || (state == GAMESTATE_ENDING && substate > 1) || state == GAMESTATE_GOTO_CUSTOM_LOBBY)
    draw_clear_alpha(c_black, 1);

if (state == -1)
{
    tx = _xv + 168;
    ty = _yv + 48;
    scrDrawMenuBorder(tx, ty, 144, 104);
    scrStringDrawLimit(tx + 16, ty + 16, "resume_game", 14);
    scrStringDrawLimit(tx + 16, ty + 32, "restart_level", 14);
    scrStringDrawLimit(tx + 16, ty + 48, "save_undo_pt", 14);
    scrStringDrawLimit(tx + 16, ty + 64, "remove_undo_pt", 14);
    
    if (editMode == 0)
        scrStringDrawLimit(tx + 16, ty + 80, "exit_level", 14);
    else
        scrStringDrawLimit(tx + 16, ty + 80, "end_test", 14);
    
    draw_sprite(s18_Hand, 0, tx - 8, ty + 14 + (menuSel * 16));
}
else if (state == 101)
{
    draw_rectangle_color(_xv + 192, _yv + 80, (_xv + 288) - 1, (_yv + 80 + 48) - 1, cb, cb, cb, cb, false);
    scrSetFont(global.fontTall);
    scrStringDrawCenterAltExt(_xv + 240, _yv + 96, "you_win", 0, 10, 4);
    scrSetFont(global.fontDefault);
}
else if (state == 1000)
{
    if (t > 210)
    {
        draw_rectangle_color(_xv + 192, _yv + 80, (_xv + 288) - 1, (_yv + 80 + 48) - 1, cb, cb, cb, cb, false);
        scrSetFont(global.fontTall);
        scrStringDrawCenterAltExt(_xv + 240, _yv + 96, "you_win", 0, 10, 4);
        scrSetFont(global.fontDefault);
    }
}

if (state == -2 || state == -3)
{
}
else if (state == 200 || state == 1000)
{
}
else if (currLevel == 0)
{
    if (instance_exists(o18_Player) && !oGame.fadeOut && !oGame.fadeIn)
    {
        if (o18_Player.moveTimer == 0)
        {
            var obj = instance_position(o18_Player.x + 8, o18_Player.y + 8, o18_LevelWarp);
            
            if (verify(obj))
            {
                scrSetFont(global.fontTall);
                draw_text_bg_centered(_xv + 192, (_yv + 216) - 32, scrStringExt("warp_to_level", string(obj.level), 42, 4), 0, 8, 16, false);
                scrSetFont(global.fontDefault);
            }
        }
    }
    
    if (!oGame.fadeOut && !oGame.fadeIn)
    {
        draw_sprite(s18_StarIcon, 0, _xv + 12, _yv + 16);
        scrSetFont(global.fontTallBG);
        draw_text(_xv + 28, _yv + 16, string(levelsCompleted));
        scrSetFont(global.fontDefault);
    }
}
else
{
    if (!oGame.fadeIn && !oGame.fadeOut)
    {
        scrSetFont(global.fontTall);
        
        if (currLevel >= 0 && currLevel < 10)
            str = "0" + string(currLevel);
        else
            str = string(currLevel);
        
        draw_text(_xv + 32 + 8, _yv + 16 + 6, str);
        
        if (state == 201)
        {
            scrStringDrawExt(_xv + 32, _yv + 88, "test", 0, 5, 0);
            scrStringDrawExt(_xv + 32, _yv + 120, "reset", 0, 5, 0);
            scrStringDrawExt(_xv + 32, _yv + 152, "code", 0, 5, 0);
            scrStringDrawExt(_xv + 32, _yv + 184, "exit", 0, 5, 0);
            tx = _xv + 80;
            ty = _yv + 90;
            
            if (substate == 1)
                draw_sprite(s18_HandLeft, 0, tx, ty + (menuSel * 32));
        }
        
        scrSetFont(global.fontDefault);
        
        if (undoPointExists)
            scrStringDrawCenterAltExt(_xv + 48, _yv + 48 + 12, "undo_pt", 0, 7, 0);
        else
            draw_text_centered(_xv + 48, _yv + 48 + 12, "-", 8);
        
        if (drawUndoMsgCount > 0)
        {
            drawUndoMsgCount -= 1;
            draw_rectangle_color(_xv, (_yv + 216) - 32, _xv + 384, _yv + 216, cb, cb, cb, cb, false);
            scrStringDrawCenterAltExt(_xv + 192, (_yv + 216) - 20, "new_undo_pt", 0, 42, 4);
        }
    }
    
    if (state == 201)
    {
        if (substate == 2)
        {
            if (playerType == 1)
                draw_sprite(s18_EditSelect, 1, 3552, 672);
            else
                draw_sprite(s18_EditSelect, 0, 3552, 672);
            
            draw_sprite(s18_Hand, 0, mx - 4, my + 4);
        }
        else if (substate == 3 || substate == 4)
        {
            draw_rectangle_color(3552, 672, 3840, 888, cb, cb, cb, cb, false);
            tx = 3572;
            ty = 736;
            
            if (substate == 3)
            {
            }
            else
            {
                scrStringDrawWrap(tx, 688, "enter_a_code", 8, 256);
            }
            
            for (j = 0; j < 12; j++)
            {
                for (i = 0; i < 16; i++)
                {
                    if (substate == 4 && mx == i && my == j && codeBlink)
                        continue;
                    
                    mapStr = string(mapEdit[i + (j * 16)]);
                    
                    switch (mapEdit[i + (j * 16)])
                    {
                        case 10:
                            mapStr = "A";
                            break;
                        
                        case 11:
                            mapStr = "B";
                            break;
                        
                        case 12:
                            mapStr = "C";
                            break;
                        
                        case 13:
                            mapStr = "D";
                            break;
                        
                        case 14:
                            mapStr = "E";
                            break;
                        
                        case 15:
                            mapStr = "F";
                            break;
                        
                        case 16:
                            mapStr = "G";
                            break;
                        
                        case 17:
                            mapStr = "H";
                            break;
                        
                        case 18:
                            mapStr = "I";
                            break;
                        
                        case 19:
                            mapStr = "J";
                            break;
                        
                        case 20:
                            mapStr = "K";
                            break;
                        
                        case 21:
                            mapStr = "L";
                            break;
                        
                        case 22:
                            mapStr = "M";
                            break;
                        
                        case 23:
                            mapStr = "N";
                            break;
                        
                        case 24:
                            mapStr = "O";
                            break;
                        
                        case 25:
                            mapStr = "P";
                            break;
                        
                        case 26:
                            mapStr = "Q";
                            break;
                        
                        case 27:
                            mapStr = "R";
                            break;
                        
                        case 28:
                            mapStr = "S";
                            break;
                    }
                    
                    if (mapEdit[i + (j * 16)] == 0)
                        draw_set_colour(global.palette[16]);
                    
                    draw_text(tx + (i * 16), ty + (j * 12), mapStr);
                    draw_set_colour(c_white);
                }
            }
        }
    }
}

if (debug)
{
    draw_text(_xv, _yv, "MODE " + string(mode) + ", STATES: (" + string(prevState) + ")->" + string(state) + ", PTYPE: " + string(playerType));
    
    for (j = 0; j < 12; j++)
    {
        for (i = 0; i < 16; i++)
        {
            draw_text(_xv + (i * 16), _yv + (j * 8) + 8, mapOrig[i + (j * 16)]);
            draw_text(_xv + (i * 16), _yv + (j * 8) + 8 + 104, string(mapEdit[i + (j * 16)]));
        }
    }
    
    for (j = 0; j < 12; j++)
    {
        i = 0;
        
        while (i < 16)
            i++;
    }
}
