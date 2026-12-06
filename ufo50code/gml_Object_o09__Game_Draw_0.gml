var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));

if (state == GAMESTATE_CONTINUE || state == GAMESTATE_CONTINUE_SELECT)
{
    scrSetFont(global.fontTall);
    scrDrawTextCentered(scrString("game_over"), _xv, _yv + 32, 8, 384);
    scrSetFont(global.fontDefault);
    draw_sprite(s09_UfoLight, 0, _xv + 192, _yv + 104);
    draw_sprite(s09_Shadow, 44, _xv + 192, _yv + 108);
    
    if (debugOn)
        draw_text(_xv, _yv + 8, string(p1_sel) + "," + string(p2_sel));
    
    if (state == GAMESTATE_CONTINUE_SELECT && endSel == 0)
    {
        if (p1_type == 0)
            draw_sprite(s09_pJay, 44, _xv + 192, (_yv + 108) - 16);
        else if (p1_type == 1)
            draw_sprite(s09_pCat, 44, _xv + 192, (_yv + 108) - 16);
        else if (p1_type == 2)
            draw_sprite(s09_pVictor, 44, _xv + 192, (_yv + 108) - 16);
        else if (p1_type == 3)
            draw_sprite(s09_pAmy, 44, _xv + 192, (_yv + 108) - 16);
    }
    else if (p1_type == 0)
    {
        draw_sprite(s09_pJay, 31, _xv + 192, _yv + 108);
    }
    else if (p1_type == 1)
    {
        draw_sprite(s09_pCat, 31, _xv + 192, _yv + 108);
    }
    else if (p1_type == 2)
    {
        draw_sprite(s09_pVictor, 31, _xv + 192, _yv + 108);
    }
    else if (p1_type == 3)
    {
        draw_sprite(s09_pAmy, 31, _xv + 192, _yv + 108);
    }
    
    if (endSel == 0)
        draw_sprite(s09_iChainsaw, 0, (_xv + 192 + 32) - 80, _yv + 108 + 26 + 8);
    else
        draw_sprite(s09_iChainsaw, 0, (_xv + 192 + 32) - 80, _yv + 108 + 26 + 16 + 8);
    
    if (state == GAMESTATE_CONTINUE)
    {
        draw_text(_xv + 192, _yv + 108 + 32, scrString("continue"));
        draw_text(_xv + 192, _yv + 108 + 32 + 16, scrString("end"));
    }
    else if ((miscCount % 3) == 0)
    {
        if (endSel == 0)
            draw_text(_xv + 192, _yv + 108 + 32, scrString("continue"));
        else
            draw_text(_xv + 192, _yv + 108 + 32 + 16, scrString("end"));
    }
    
    draw_set_colour(global.palette[9]);
    draw_rectangle(_xv, (_yv + 216) - 24, _xv + 384, _yv + 216, false);
    draw_set_colour(c_white);
    draw_text(_xv + 16, (_yv + 216) - 16, gameOverMessage);
}
else if (state == GAMESTATE_CONTINUE_ENDGAME)
{
    if (miscCount > (tGameOver - 30))
    {
        draw_clear_alpha(c_black, 1);
    }
    else
    {
        scrSetFont(global.fontTall);
        scrDrawTextCentered(scrString("game_over"), _xv, _yv + 24, 8, 384);
        scrSetFont(global.fontDefault);
    }
}
else if (state == GAMESTATE_ENDING_CREDITS && substate > 2)
{
    scrSetFont(global.fontTall);
    scrDrawTextCentered(scrString("the_end"), _xv, _yv + 100, 8, 384);
    scrSetFont(global.fontDefault);
}
else if (state == GAMESTATE_PLAY || state == GAMESTATE_SURVIVAL)
{
    if (!instance_exists(o09_Map) && !instance_exists(o09_PlayerEnter) && !instance_exists(o09_PlayerAbduct) && !oGame.fadeOut && dispCount == 0)
    {
        if (numPlayers == 2 && p1_hp < 1 && p2_hp > 0 && instance_exists(p1) && instance_exists(p1.ghost) && p1.ghost.waitTimer == 0)
        {
            if (p2_hp > playerReviveThreshHP && sector != 15)
                scrDrawTextInput(_xv + 16, _yv + 16, scrStringVal("press_button_rejoin", "[2]"), 0, 0, 0);
            else
                draw_text(_xv + 16, _yv + 16, scrString("cant_rejoin"));
        }
        else
        {
            draw_rectangle(_xv + 24, _yv + 8, _xv + 124 + 2, _yv + 16, false);
            scrDrawVarBar(_xv + 24 + 1, _yv + 8 + 1, _xv + 124 + 1, (_yv + 16) - 1, 0, p1_hp, p1_hpMax, global.palette[3], global.palette[9]);
            draw_sprite(s09_Portraits, p1_type, _xv + 8, _yv + 8);
            draw_set_colour(c_white);
            
            if (state != 666)
                draw_text(_xv + 24, _yv + 24, "$" + string(p1_cash) + ".00");
        }
        
        if (numPlayers == 2)
        {
            if (p2_hp < 1 && p1_hp > 0 && instance_exists(p2) && instance_exists(p2.ghost) && p2.ghost.waitTimer == 0)
            {
                if (p1_hp > playerReviveThreshHP && sector != 15)
                    scrDrawTextInput((_xv + 384) - 192, _yv + 16, scrStringVal("press_button_rejoin", "[2]"), 1, 0, 0);
                else
                    draw_text((_xv + 384) - 192, _yv + 16, scrString("cant_rejoin"));
            }
            else
            {
                draw_rectangle(_xv + 231 + 24, _yv + 8 + 2, _xv + 231 + 124 + 2, _yv + 16 + 2, false);
                scrDrawVarBar(_xv + 231 + 24 + 1, _yv + 8 + 1 + 2, _xv + 231 + 124 + 1, ((_yv + 16) - 1) + 2, 3, p2_hp, p2_hpMax, global.palette[3], global.palette[9]);
                draw_sprite(s09_Portraits, p2_type, (_xv + 384) - 24, _yv + 8);
                draw_set_colour(c_white);
                
                if (state != 666)
                {
                    if (p2_cash < 10)
                        draw_text((_xv + 384) - 64, _yv + 24, "$" + string(p2_cash) + ".00");
                    else if (p2_cash > 99)
                        draw_text((_xv + 384) - 64 - 16, _yv + 24, "$" + string(p2_cash) + ".00");
                    else
                        draw_text((_xv + 384) - 64 - 8, _yv + 24, "$" + string(p2_cash) + ".00");
                }
            }
        }
    }
}
else if (state == GAMESTATE_DIED)
{
    draw_sprite(s09_TopBlack, 0, _xv, _yv);
    scrSetFont(global.fontTall);
    scrDrawTextCentered(scrString("youre_dead"), _xv, _yv + 24, 8, 384);
    scrSetFont(global.fontDefault);
}
else if (state == GAMESTATE_CHARSELECT)
{
    var _xP1 = _xv + (p1_sel * 96);
    var _xP2 = _xv + (p2_sel * 96);
    var _yTop = _yv + 24;
    var _jpImg = 0;
    
    if (global.language == global.LANG_JAPANESE)
        _jpImg = 4;
    
    if (p1_ready > 0)
        draw_sprite(s09_CharP, 2 + _jpImg, _xP1, _yTop);
    else
        draw_sprite(s09_CharP, 0 + _jpImg, _xP1, _yTop);
    
    if (numPlayers == 2)
    {
        if (p2_ready > 0)
            draw_sprite(s09_CharP, 3 + _jpImg, _xP2, _yTop);
        else
            draw_sprite(s09_CharP, 1 + _jpImg, _xP2, _yTop);
    }
    
    for (var i = 0; i < 4; i++)
    {
        _x = _xv + (96 * i);
        var _img = i * 3;
        
        if (p1_sel == i)
            _img += (p1_ready_toggle + 1);
        
        if (numPlayers == 2 && p2_sel == i)
            _img += (p2_ready_toggle + 1);
        
        draw_sprite(s09_CharAll, _img, _x, _yTop);
    }
    
    scrSetFont(global.fontTall);
    var _x = _xv + 8;
    var _y = _yv + 128;
    draw_text(_x, _y - 8, base_name[p1_sel]);
    draw_text(_x + 64, _y + 16, scrString("stat_power"));
    draw_text(_x + 64, _y + 32, scrString("stat_recov"));
    draw_text(_x + 64, _y + 48, scrString("stat_tough"));
    draw_text(_x + 64, _y + 64, scrString("stat_throw"));
    scrSetFont(global.fontDefault);
    draw_text(_x + 64, _y, scrString(base_desc[p1_sel]));
    
    for (var i = 0; i < 4; i++)
    {
        var _xi = _xv + 128 + (16 * i);
        
        if (i <= p1_power)
            draw_sprite(s09_CharSkull, 0, _xi, _y + 16);
        
        if (i <= p1_recov)
            draw_sprite(s09_CharSkull, 0, _xi, _y + 32);
        
        if (i <= p1_tough)
            draw_sprite(s09_CharSkull, 0, _xi, _y + 48);
        
        if (i <= p1_throw)
            draw_sprite(s09_CharSkull, 0, _xi, _y + 64);
    }
    
    draw_sprite(base_sprite[p1_sel], p1_char_frame, _x + 32, _y + 64);
    
    if (numPlayers == 2)
    {
        scrSetFont(global.fontTall);
        m = 192;
        _x = _xv + 192 + 8;
        _y = _yv + 128;
        draw_text(_x, _y - 8, base_name[p2_sel]);
        draw_text(_x + 64, _y + 16, scrString("stat_power"));
        draw_text(_x + 64, _y + 32, scrString("stat_recov"));
        draw_text(_x + 64, _y + 48, scrString("stat_tough"));
        draw_text(_x + 64, _y + 64, scrString("stat_throw"));
        scrSetFont(global.fontDefault);
        draw_text(_x + 64, _y, scrString(base_desc[p2_sel]));
        
        for (var i = 0; i < 4; i++)
        {
            var _xi = _xv + 320 + (16 * i);
            
            if (i <= p2_power)
                draw_sprite(s09_CharSkull, 0, _xi, _y + 16);
            
            if (i <= p2_recov)
                draw_sprite(s09_CharSkull, 0, _xi, _y + 32);
            
            if (i <= p2_tough)
                draw_sprite(s09_CharSkull, 0, _xi, _y + 48);
            
            if (i <= p2_throw)
                draw_sprite(s09_CharSkull, 0, _xi, _y + 64);
        }
        
        draw_sprite(base_sprite[p2_sel], p2_char_frame, _x + 32, _y + 64);
    }
}
else if (state == GAMESTATE_SHOP)
{
    if (!oGame.fadeIn && !oGame.fadeOut)
    {
        draw_rectangle(_xv + 24, _yv + 8, _xv + 124 + 2, _yv + 16, false);
        scrDrawVarBar(_xv + 24 + 1, _yv + 8 + 1, _xv + 124 + 1, (_yv + 16) - 1, 0, p1_hp, p1_hpMax, global.palette[3], global.palette[9]);
        draw_sprite(s09_Portraits, p1_type, _xv + 8, _yv + 8);
        draw_set_colour(c_white);
        draw_text(_xv + 24, _yv + 24, "$" + string(p1_cash) + ".00");
        
        if (numPlayers == 2)
        {
            draw_rectangle(_xv + 231 + 24, _yv + 8 + 2, _xv + 231 + 124 + 2, _yv + 16 + 2, false);
            scrDrawVarBar(_xv + 231 + 24 + 1, _yv + 8 + 1 + 2, _xv + 231 + 124 + 1, ((_yv + 16) - 1) + 2, 3, p2_hp, p2_hpMax, global.palette[3], global.palette[9]);
            draw_sprite(s09_Portraits, p2_type, (_xv + 384) - 24, _yv + 8);
            draw_set_colour(c_white);
            
            if (p2_cash < 10)
                draw_text((_xv + 384) - 64, _yv + 24, "$" + string(p2_cash) + ".00");
            else if (p2_cash > 99)
                draw_text((_xv + 384) - 64 - 16, _yv + 24, "$" + string(p2_cash) + ".00");
            else
                draw_text((_xv + 384) - 64 - 8, _yv + 24, "$" + string(p2_cash) + ".00");
        }
        
        scrSetFont(global.fontTall);
        scrDrawTextCenteredPoint("SHOP", _xv + 192, _yv + 8, 8);
        
        if (p1_ready)
        {
            scrSetFont(global.fontTall);
            scrDrawTextCenteredPoint(scrString("p1_ready"), _xv + 96, (_yv + 96) - 24, 8);
        }
        else
        {
            _x = _xv + 16;
            _y = _yv + 48;
            
            if (p1_hp == p1_hpMax)
                draw_sprite(s09_ShopItems, 5, _x, _y);
            else
                draw_sprite(s09_ShopItems, 0, _x, _y);
            
            if (p1_power > 1)
                draw_sprite(s09_ShopItems, 6, _x + 32, _y);
            else
                draw_sprite(s09_ShopItems, 1, _x + 32, _y);
            
            if (p1_recov > 1)
                draw_sprite(s09_ShopItems, 7, _x + 64, _y);
            else
                draw_sprite(s09_ShopItems, 2, _x + 64, _y);
            
            if (p1_tough > 1)
                draw_sprite(s09_ShopItems, 8, _x + 96, _y);
            else
                draw_sprite(s09_ShopItems, 3, _x + 96, _y);
            
            draw_sprite(s09_ShopItems, 4, _x + 128, _y);
            draw_sprite(s09_ShopItems, 9, _x + (32 * p1_sel), _y);
            _x = _xv + 96;
            _y = _yv + 96;
            scrSetFont(global.fontTall);
            a = 0;
            b = 0;
            c = 0;
            
            if (p1_sel == 0)
            {
                scrDrawTextCenteredPoint(scrString("shop_burger"), _x, _y, 8);
                scrSetFont(global.fontDefault);
                scrDrawTextCenteredPoint(scrString("shop_burger_desc"), _x, _y + 16, 8);
            }
            else if (p1_sel == 1)
            {
                scrDrawTextCenteredPoint(scrStringVal("shop_weights", upgradePrice), _x, _y, 8);
                scrSetFont(global.fontDefault);
                scrDrawTextCenteredPoint(scrString("shop_weights_desc"), _x, _y + 16, 8);
                
                if (p1_power < 2)
                    a = 1;
            }
            else if (p1_sel == 2)
            {
                scrDrawTextCenteredPoint(scrStringVal("shop_jrope", upgradePrice), _x, _y, 8);
                scrSetFont(global.fontDefault);
                scrDrawTextCenteredPoint(scrString("shop_jrope_desc"), _x, _y + 16, 8);
                
                if (p1_recov < 2)
                    b = 1;
            }
            else if (p1_sel == 3)
            {
                scrDrawTextCenteredPoint(scrStringVal("shop_headgear", upgradePrice), _x, _y, 8);
                scrSetFont(global.fontDefault);
                scrDrawTextCenteredPoint(scrString("shop_headgear_desc"), _x, _y + 16, 8);
                
                if (p1_tough < 2)
                    c = 1;
            }
            else if (p1_sel == 4)
            {
                scrDrawTextCenteredPoint(scrString("shop_exit"), _x, _y, 8);
            }
        }
        
        if (numPlayers == 2)
        {
            if (p2_ready)
            {
                scrSetFont(global.fontTall);
                scrDrawTextCenteredPoint(scrString("p2_ready"), _xv + 96 + 192, (_yv + 96) - 24, 8);
            }
            else
            {
                _x = _xv + 192 + 16;
                _y = _yv + 48;
                
                if (p2_hp == p2_hpMax)
                    draw_sprite(s09_ShopItems, 5, _x, _y);
                else
                    draw_sprite(s09_ShopItems, 0, _x, _y);
                
                if (p2_power > 1)
                    draw_sprite(s09_ShopItems, 6, _x + 32, _y);
                else
                    draw_sprite(s09_ShopItems, 1, _x + 32, _y);
                
                if (p2_recov > 1)
                    draw_sprite(s09_ShopItems, 7, _x + 64, _y);
                else
                    draw_sprite(s09_ShopItems, 2, _x + 64, _y);
                
                if (p2_tough > 1)
                    draw_sprite(s09_ShopItems, 8, _x + 96, _y);
                else
                    draw_sprite(s09_ShopItems, 3, _x + 96, _y);
                
                draw_sprite(s09_ShopItems, 4, _x + 128, _y);
                draw_sprite(s09_ShopItems, 9, _x + (32 * p2_sel), _y);
                _x = _xv + 96 + 192;
                _y = _yv + 96;
                scrSetFont(global.fontTall);
                a2 = 0;
                b2 = 0;
                c2 = 0;
                
                if (p2_sel == 0)
                {
                    scrDrawTextCenteredPoint(scrString("shop_burger"), _x, _y, 8);
                    scrSetFont(global.fontDefault);
                    scrDrawTextCenteredPoint(scrString("shop_burger_desc"), _x, _y + 16, 8);
                }
                else if (p2_sel == 1)
                {
                    scrDrawTextCenteredPoint(scrString("shop_weights") + string(upgradePrice), _x, _y, 8);
                    scrSetFont(global.fontDefault);
                    scrDrawTextCenteredPoint(scrString("shop_weights_desc"), _x, _y + 16, 8);
                    
                    if (p2_power < 2)
                        a2 = 1;
                }
                else if (p2_sel == 2)
                {
                    scrDrawTextCenteredPoint(scrString("shop_jrope") + string(upgradePrice), _x, _y, 8);
                    scrSetFont(global.fontDefault);
                    scrDrawTextCenteredPoint(scrString("shop_jrope_desc"), _x, _y + 16, 8);
                    
                    if (p2_recov < 2)
                        b2 = 1;
                }
                else if (p2_sel == 3)
                {
                    scrDrawTextCenteredPoint(scrString("shop_headgear") + string(upgradePrice), _x, _y, 8);
                    scrSetFont(global.fontDefault);
                    scrDrawTextCenteredPoint(scrString("shop_headgear_desc"), _x, _y + 16, 8);
                    
                    if (p2_tough < 2)
                        c2 = 1;
                }
                else if (p2_sel == 4)
                {
                    scrDrawTextCenteredPoint(scrString("shop_exit"), _x, _y, 8);
                }
            }
        }
        
        var _x = _xv + 128;
        var _y = _yv + 128;
        scrSetFont(global.fontTall);
        draw_text(_xv + 64 + 8, _y + 16, scrString("stat_power"));
        draw_text(_xv + 64 + 8, _y + 32, scrString("stat_recov"));
        draw_text(_xv + 64 + 8, _y + 48, scrString("stat_tough"));
        draw_text(_xv + 64 + 8, _y + 64, scrString("stat_throw"));
        
        for (var i = 0; i < (p1_power + 1 + a); i++)
        {
            if (a == 1 && i == (p1_power + a))
            {
                if (p1_power < 2)
                    draw_sprite(s09_CharSkull, 1, _x + (16 * i), _y + 16);
            }
            else
            {
                draw_sprite(s09_CharSkull, 0, _x + (16 * i), _y + 16);
            }
        }
        
        for (var i = 0; i < (p1_recov + 1 + b); i++)
        {
            if (b == 1 && i == (p1_recov + b))
            {
                if (p1_recov < 2)
                    draw_sprite(s09_CharSkull, 1, _x + (16 * i), _y + 32);
            }
            else
            {
                draw_sprite(s09_CharSkull, 0, _x + (16 * i), _y + 32);
            }
        }
        
        for (var i = 0; i < (p1_tough + 1 + c); i++)
        {
            if (c == 1 && i == (p1_tough + c))
            {
                if (p1_tough < 2)
                    draw_sprite(s09_CharSkull, 1, _x + (16 * i), _y + 48);
            }
            else
            {
                draw_sprite(s09_CharSkull, 0, _x + (16 * i), _y + 48);
            }
        }
        
        for (var i = 0; i < (p1_throw + 1); i++)
            draw_sprite(s09_CharSkull, 0, _x + (16 * i), _y + 64);
        
        draw_sprite(base_sprite[p1_type], 0, _xv + 40, _yv + 192);
        
        if (numPlayers == 2)
        {
            _x = _xv + 128 + 192;
            _y = _yv + 128;
            draw_text(_xv + 64 + 8 + 192, _y + 16, scrString("stat_power"));
            draw_text(_xv + 64 + 8 + 192, _y + 32, scrString("stat_recov"));
            draw_text(_xv + 64 + 8 + 192, _y + 48, scrString("stat_tough"));
            draw_text(_xv + 64 + 8 + 192, _y + 64, scrString("stat_throw"));
            
            for (var i = 0; i < (p2_power + 1 + a2); i++)
            {
                if (a2 == 1 && i == (p2_power + a2))
                {
                    if (p2_power < 2)
                        draw_sprite(s09_CharSkull, 1, _x + (16 * i), _y + 16);
                }
                else
                {
                    draw_sprite(s09_CharSkull, 0, _x + (16 * i), _y + 16);
                }
            }
            
            for (var i = 0; i < (p2_recov + 1 + b2); i++)
            {
                if (b2 == 1 && i == (p2_recov + b2))
                {
                    if (p2_recov < 2)
                        draw_sprite(s09_CharSkull, 1, _x + (16 * i), _y + 32);
                }
                else
                {
                    draw_sprite(s09_CharSkull, 0, _x + (16 * i), _y + 32);
                }
            }
            
            for (var i = 0; i < (p2_tough + 1 + c2); i++)
            {
                if (c2 == 1 && i == (p2_tough + c2))
                    draw_sprite(s09_CharSkull, 1, _x + (16 * i), _y + 48);
                else
                    draw_sprite(s09_CharSkull, 0, _x + (16 * i), _y + 48);
            }
            
            for (var i = 0; i < (p2_throw + 1); i++)
                draw_sprite(s09_CharSkull, 0, _x + (16 * i), _y + 64);
            
            draw_sprite(base_sprite[p2_type], 0, _xv + 232, _yv + 192);
        }
        
        scrSetFont(global.fontDefault);
    }
}

if (state == GAMESTATE_SHOP_PREP || state == GAMESTATE_ENDING_JUMP)
    draw_sprite(s09_TopBlack, 0, _xv, _yv);

if (dispCount > 0)
{
    if (stageEnd)
    {
        draw_sprite(s09_TopBlack, 0, _xv, _yv);
        scrSetFont(global.fontTall);
        scrDrawTextCentered(scrString("stage_end"), _xv, _yv + 24, 8, 384);
        scrSetFont(global.fontDefault);
    }
}

if (godMode)
{
    scrSetFont(global.fontTall);
    scrDrawTextCentered("GODMODE", _xv, _yv, 8, 384);
    scrSetFont(global.fontDefault);
}

if (debugOn)
{
    if (state == GAMESTATE_PLAY)
    {
        draw_text(_xv + 8, _yv + 32, "SEC: " + string(sector) + ", KC: " + string(killCount) + ", KCB: " + string(killCountBig) + ", GC: " + string(genCount) + ", A4: " + string(alarm[4]));
        draw_text(_xv + 8, _yv + 32 + 16, "EKT: " + string(debugEnemyKilledType) + ", APP: " + string(numEnemyApproach));
        draw_text(_xv + 8, _yv + 32 + 32, "AREAW: " + string(areaWidth));
        draw_text(_xv + 8, _yv + 32 + 48, "STATE: " + string(state) + ", CB: " + string(cashBest) + ", DM: " + string(dogMode) + ", ITEM1: " + string(p1_item) + ", ITEM2: " + string(p2_item));
    }
    else
    {
        draw_text(_xv + 8, _yv + 8, "STATE: " + string(state) + ", AREAX: " + string(areaX) + ", AREAY: " + string(areaY));
    }
}
