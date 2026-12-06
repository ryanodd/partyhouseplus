function scr45_UIStageGuin(arg0)
{
    if (instance_exists(oTextBox))
        exit;
    
    if (!instance_exists(o45__pTop))
        exit;
    
    if (modeTransition != 0)
        exit;
    
    with (o45_eHawk)
    {
        if (mode == 0)
            exit;
    }
    
    var _xview = camera_get_view_x(view_get_camera(0));
    var _yview = camera_get_view_y(view_get_camera(0));
    var _ok = true;
    
    with (o45__pTop)
    {
        if (gui_intro < 100)
            _ok = false;
    }
    
    if (_ok)
    {
        var nextItemX = _xview + 54 + 6;
        var nextItemY = ((_yview + 216) - 32) + 3;
        var currItemX = _xview + 28;
        var currItemY = (_yview + 216) - 32;
        var n = 0;
        
        if (cardRed && cardGreen && cardBlue)
            n = 7;
        else if (cardRed && cardGreen)
            n = 4;
        else if (cardRed && cardBlue)
            n = 5;
        else if (cardBlue && cardGreen)
            n = 6;
        else if (cardRed)
            n = 1;
        else if (cardGreen)
            n = 2;
        else if (cardBlue)
            n = 3;
        
        draw_sprite(s45_hudCards, n, _xview + 8, (_yview + 216) - 32);
        draw_sprite(s45_hudItemBig, currItem, currItemX, currItemY);
        draw_sprite(s45_hudItemSmall, nextItem, nextItemX, nextItemY);
        scrDrawTextInput(currItemX + 16, currItemY + 8, "[1]", 0, 0, false);
        scrDrawTextInput(nextItemX + 16, nextItemY + 5, "[2]", 0, 0, false);
        
        if (currItem == 0)
            n = tranqs;
        else if (currItem == 1)
            n = bullets;
        else if (currItem == 2)
            n = grenades;
        else if (currItem == 3)
            n = stunNades;
        
        draw_text(currItemX + 16, currItemY + 1, string(n));
        draw_sprite(s45_OwlPortraits, state - 1, _xview + 8, _yview + 8);
        
        for (var i = 0; i < hpMax; i++)
        {
            if (i >= hp)
                draw_sprite(s45_hpMark, 1, _xview + 32 + (i * 8), _yview + 8);
            else
                draw_sprite(s45_hpMark, 0, _xview + 32 + (i * 8), _yview + 8);
        }
        
        for (var i = 0; i < min(o45__pTop.recoveries + recoveriesExtra, 5); i++)
        {
            if (i < o45__pTop.recoveries)
                draw_sprite(s45_OwlMedal, 0, _xview + 16, _yview + 32 + (i * 8));
            else
                draw_sprite(s45_OwlMedal, 1, _xview + 16, _yview + 32 + (i * 8));
        }
        
        if ((o45__pTop.recoveries + recoveriesExtra) > 5)
        {
            scrSetFont(global.fontDefault);
            draw_set_halign(fa_right);
            draw_text(_xview + 24, _yview + 32 + 40, string("+{0}", (o45__pTop.recoveries + recoveriesExtra) - 5));
        }
        
        draw_set_halign(fa_right);
        scrSetFont(global.fontTall);
        draw_text((_xview + 384) - 8, _yview + 8, string_replace_all(string_format(arg0, 4, 0), " ", "0"));
        scrSetFont(global.fontDefault);
        
        if (instance_exists(o45_HackSquare) || instance_exists(o45_eHawk) || instance_exists(o45_eHackoon))
        {
            draw_set_color(global.palette[15]);
            draw_text((_xview + 384) - 8, _yview + 24, scrString("guin_room_boss"));
        }
        else if (sneakList != -1)
        {
            if (ds_list_find_index(o45__Game.sneakList, o45__Game.currArea) == -1)
            {
                if (spotted != 2)
                    draw_set_color(global.palette[8]);
                else
                    draw_set_color(global.palette[15]);
                
                draw_text((_xview + 384) - 8, _yview + 24, "+" + string(o45__Game.guinScoreMax - (floor(o45__Game.guinScoreMax / 2) * spotted)));
            }
            else
            {
                draw_set_color(global.palette[8]);
                draw_text((_xview + 384) - 8, _yview + 24, scrString("guin_room_done"));
            }
        }
        
        draw_set_color(global.palette[0]);
        draw_set_halign(fa_left);
    }
    
    if (modeTransition > 0)
    {
        draw_set_color(c_black);
        
        for (var i = 0; i < 216; i += 16)
            draw_rectangle((_xview + 384) - ((modeTransition div 32) * 32) - ((i + ((modeTransition div 64) * 64)) % 64) - (i % 48), _yview + i, _xview + 384, _yview + i + 16, 0);
        
        draw_set_color(c_white);
        depth = -100;
        
        if (modeTransition > 384)
        {
            scrSetFont(global.fontTall);
            scrDrawTextCentered(scrString("mission_start"), _xview, _yview + 108, 8, 384);
            scrSetFont(global.fontDefault);
        }
    }
}
