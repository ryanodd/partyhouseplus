scrFontDefault();

if (state == STATE_OPTIONS)
{
    draw_set_color(global.palette[0]);
    draw_rectangle(camera_get_view_x(view_get_camera(0)) + 118, camera_get_view_y(view_get_camera(0)) + 32, camera_get_view_x(view_get_camera(0)) + 264, camera_get_view_y(view_get_camera(0)) + 160, 0);
    var _x = camera_get_view_x(view_get_camera(0)) + 128;
    var _y = camera_get_view_y(view_get_camera(0)) + 72;
    scrSetFont(global.fontTall);
    scrStringDrawCenterAltExt(camera_get_view_x(view_get_camera(0)) + 192, _y - 24, "match_options", 0, 16, 4);
    draw_set_color(global.palette[24]);
    scrSetFont(global.fontNoShadow);
    var _optionname;
    _optionname[0] = scrStringVal("option_goal", global.g22_scoreGoal);
    
    if (global.g22_scoreGoal == 21)
        _optionname[0] = scrString("option_goal_infinite");
    
    if (!global.g22_timeActive)
        _optionname[1] = scrString("option_time_none");
    else
        _optionname[1] = scrStringVal("option_time", global.g22_timeLimit);
    
    if (global.g22_timeLimit == 1 || global.g22_timeLimit == 3 || global.g22_timeLimit == 4 || global.g22_timeLimit == 6 || global.g22_timeLimit == 8 || global.g22_timeLimit == 10)
        _optionname[1] = string_replace(_optionname[1], "ふん", "ぷん");
    
    if (global.g22_enforceRules)
        _optionname[2] = scrString("option_laws_on");
    else
        _optionname[2] = scrString("option_laws_off");
    
    if (global.g22_speed == 0.8)
        _optionname[3] = scrString("option_speed_normal");
    else if (global.g22_speed == 1)
        _optionname[3] = scrString("option_speed_fast");
    else if (global.g22_speed == 1.2)
        _optionname[3] = scrString("option_speed_hyper");
    
    _optionname[4] = scrString("option_back");
    
    for (var i = 0; i < array_length(_optionname); i++)
    {
        draw_text(_x, _y + 8 + (i * 16), _optionname[i]);
        
        if (i == sel && (miscCount % 2) == 0)
            draw_sprite(s22_HandP1, 0, _x + string_width(_optionname[i]) + 6, _y + 2 + (i * 16));
    }
}
else if (state == STATE_CHAR_SELECT)
{
    scrSetFont(global.fontTall);
    var _str = string_line_breaks(scrString("select_fighter"), 18, 2);
    draw_text_ce(192, 256, _str[0], 4);
    draw_text_ce(192, 272, _str[1], 4);
    var _stats;
    _stats[0] = 2;
    _stats[1] = 2;
    _stats[2] = 2;
    
    switch (o22_HandLeft.sel)
    {
        case 0:
            str = scrString("name_kotaro");
            _stats[2] = 3;
            break;
        
        case 1:
            str = scrString("name_ayumi");
            _stats[0] = 3;
            break;
        
        case 2:
            str = scrString("name_tomoe");
            _stats[1] = 3;
            break;
        
        case 3:
            str = scrString("name_raizo");
            _stats[1] = 1;
            _stats[2] = 3;
            break;
        
        case 4:
            str = scrString("name_chiyome");
            _stats[0] = 3;
            _stats[2] = 1;
            break;
        
        case 5:
            str = scrString("name_yamada");
            _stats[0] = 1;
            _stats[1] = 3;
            break;
    }
    
    scrSetFont(global.fontTall);
    var str = string_even(str, 3);
    scrDrawTextCenteredPoint(str, 56, 400, 8);
    scrSetFont(global.fontDefault);
    
    for (var _a = 0; _a < _stats[0]; _a++)
        draw_sprite_ext(sFX_StarRotate, 0, ((camera_get_view_x(view_get_camera(0)) + 192) - 64) + (_a * 8), 404, 1.2, 1, 0, c_black, 1);
    
    for (var _a = 0; _a < _stats[1]; _a++)
        draw_sprite_ext(sFX_StarRotate, 0, ((camera_get_view_x(view_get_camera(0)) + 192) - 64) + (_a * 8), 412, 1.2, 1, 0, c_black, 1);
    
    for (var _a = 0; _a < _stats[2]; _a++)
        draw_sprite_ext(sFX_StarRotate, 0, ((camera_get_view_x(view_get_camera(0)) + 192) - 64) + (_a * 8), 420, 1.2, 1, 0, c_black, 1);
    
    for (var _a = 0; _a < _stats[0]; _a++)
        draw_sprite(sFX_StarRotate, 0, ((camera_get_view_x(view_get_camera(0)) + 192) - 64) + (_a * 8), 403);
    
    for (var _a = 0; _a < _stats[1]; _a++)
        draw_sprite(sFX_StarRotate, 0, ((camera_get_view_x(view_get_camera(0)) + 192) - 64) + (_a * 8), 411);
    
    for (var _a = 0; _a < _stats[2]; _a++)
        draw_sprite(sFX_StarRotate, 0, ((camera_get_view_x(view_get_camera(0)) + 192) - 64) + (_a * 8), 419);
    
    if (instance_exists(o22_HandRight))
    {
        if (o22_HandRight.active)
        {
            _stats[0] = 2;
            _stats[1] = 2;
            _stats[2] = 2;
            
            switch (o22_HandRight.sel)
            {
                case 0:
                    str = scrString("name_kotaro");
                    _stats[2] = 3;
                    break;
                
                case 1:
                    str = scrString("name_ayumi");
                    _stats[0] = 3;
                    break;
                
                case 2:
                    str = scrString("name_tomoe");
                    _stats[1] = 3;
                    break;
                
                case 3:
                    str = scrString("name_raizo");
                    _stats[1] = 1;
                    _stats[2] = 3;
                    break;
                
                case 4:
                    str = scrString("name_chiyome");
                    _stats[0] = 3;
                    _stats[2] = 1;
                    break;
                
                case 5:
                    str = scrString("name_yamada");
                    _stats[0] = 1;
                    _stats[1] = 3;
                    break;
            }
            
            scrSetFont(global.fontTall);
            str = string_even(str, 3);
            scrDrawTextCenteredPoint(str, 328, 400, 8);
            scrSetFont(global.fontDefault);
            
            for (var _a = 0; _a < _stats[0]; _a++)
                draw_sprite_ext(sFX_StarRotate, 0, (camera_get_view_x(view_get_camera(0)) + 192 + 64) - (_a * 8), 404, 1.2, 1, 0, c_black, 1);
            
            for (var _a = 0; _a < _stats[1]; _a++)
                draw_sprite_ext(sFX_StarRotate, 0, (camera_get_view_x(view_get_camera(0)) + 192 + 64) - (_a * 8), 412, 1.2, 1, 0, c_black, 1);
            
            for (var _a = 0; _a < _stats[2]; _a++)
                draw_sprite_ext(sFX_StarRotate, 0, (camera_get_view_x(view_get_camera(0)) + 192 + 64) - (_a * 8), 420, 1.2, 1, 0, c_black, 1);
            
            for (var _a = 0; _a < _stats[0]; _a++)
                draw_sprite(sFX_StarRotate, 0, (camera_get_view_x(view_get_camera(0)) + 192 + 64) - (_a * 8), 403);
            
            for (var _a = 0; _a < _stats[1]; _a++)
                draw_sprite(sFX_StarRotate, 0, (camera_get_view_x(view_get_camera(0)) + 192 + 64) - (_a * 8), 411);
            
            for (var _a = 0; _a < _stats[2]; _a++)
                draw_sprite(sFX_StarRotate, 0, (camera_get_view_x(view_get_camera(0)) + 192 + 64) - (_a * 8), 419);
        }
    }
    
    scrSetFont(global.fontDefault);
    scrStringDrawCenterAltExt(camera_get_view_x(view_get_camera(0)) + 192, 400, "speed", 0, 16, 4);
    scrStringDrawCenterAltExt(camera_get_view_x(view_get_camera(0)) + 192, 408, "control", 0, 16, 4);
    scrStringDrawCenterAltExt(camera_get_view_x(view_get_camera(0)) + 192, 416, "power", 0, 16, 4);
    
    if (numPlayers == 2)
    {
        draw_text_ce(56, 424, scrStringVal("win_count", string(wins[LT])), 4);
        draw_text_ce(328, 424, scrStringVal("win_count", string(wins[RT])), 4);
    }
    
    for (var j = 0; j < 2; j++)
    {
        for (var i = 0; i < 3; i++)
        {
            var ii = i + (j * 3);
            
            if (charsDefeated[ii])
                draw_sprite(s22_CrossOut, 0, 128 + (48 * i), 304 + (48 * j));
            else if (p1_sel == ii || p2_sel == ii)
                draw_sprite(s22_CircleOut, 0, 128 + (48 * i), 304 + (48 * j));
        }
    }
}
else if (state == STATE_MATCH_PREP)
{
    draw_clear_alpha(c_black, 1);
}
else if (state == STATE_MATCH_INTRO || state == STATE_PLAY_BALL || state == STATE_MATCH_OVER)
{
    var _charge = 0;
    var _chargemax = 0;
    var _ammo = 0;
    var _chargeammo = 0;
    
    with (o22__Player)
    {
        if (faceDir == RIGHT)
        {
            _charge = max(_charge, chargeCount);
            _chargemax = max(_chargemax, chargeCountMax);
            _ammo = max(_ammo, ammo);
            _chargeammo = floor(ammo / 2);
        }
    }
    
    for (var i = 1; i <= _ammo; i++)
    {
        if ((i % 2) == 1)
            draw_sprite(s22_ChargeHUD, 0, camera_get_view_x(view_get_camera(0)) + (16 * i), camera_get_view_y(view_get_camera(0)) + 8);
        else
            draw_sprite(s22_ChargeHUD, 1, (camera_get_view_x(view_get_camera(0)) + (16 * i)) - 16, camera_get_view_y(view_get_camera(0)) + 8);
    }
    
    for (var i = 1; i <= _chargeammo; i++)
    {
        if (_charge > 1 && (_charge / _chargemax) < i && (_charge / _chargemax) > (i - 1))
        {
            draw_set_color(global.palette[(i == 1) ? 18 : ((i == 2) ? 10 : 2)]);
            draw_rectangle(camera_get_view_x(view_get_camera(0)) + 19 + (32 * (i - 1)), camera_get_view_y(view_get_camera(0)) + 11, camera_get_view_x(view_get_camera(0)) + 19 + (32 * (i - 1)) + (25 * ((_charge % _chargemax) / _chargemax)), camera_get_view_y(view_get_camera(0)) + 20, 0);
        }
        else if (_charge > 1 && (_charge / _chargemax) >= i)
        {
            draw_set_color(global.palette[(((current_time div 80) % 2) == 0) ? 2 : 10]);
            draw_rectangle(camera_get_view_x(view_get_camera(0)) + 19 + (32 * (i - 1)), camera_get_view_y(view_get_camera(0)) + 11, camera_get_view_x(view_get_camera(0)) + 19 + (32 * (i - 1)) + 25, camera_get_view_y(view_get_camera(0)) + 20, 0);
        }
    }
    
    _charge = 0;
    _chargemax = 0;
    _ammo = 0;
    _chargeammo = 0;
    
    with (o22__Player)
    {
        if (faceDir == LEFT)
        {
            _charge = max(_charge, chargeCount);
            _chargemax = max(_chargemax, chargeCountMax);
            _ammo = max(_ammo, ammo);
            _chargeammo = floor(ammo / 2);
        }
    }
    
    for (var i = 1; i <= _ammo; i++)
    {
        if ((i % 2) == 1)
            draw_sprite(s22_ChargeHUD, 0, (camera_get_view_x(view_get_camera(0)) + 384) - 16 - (16 * i), camera_get_view_y(view_get_camera(0)) + 8);
        else
            draw_sprite(s22_ChargeHUD, 1, (camera_get_view_x(view_get_camera(0)) + 384) - 16 - (16 * i), camera_get_view_y(view_get_camera(0)) + 8);
    }
    
    for (var i = 1; i <= _chargeammo; i++)
    {
        if (_charge > 1 && (_charge / _chargemax) < i && (_charge / _chargemax) > (i - 1))
        {
            draw_set_color(global.palette[(i == 1) ? 18 : ((i == 2) ? 10 : 2)]);
            draw_rectangle((camera_get_view_x(view_get_camera(0)) + 384) - 20 - (32 * (i - 1)), camera_get_view_y(view_get_camera(0)) + 11, (camera_get_view_x(view_get_camera(0)) + 384) - 19 - (32 * (i - 1)) - (26 * ((_charge % _chargemax) / _chargemax)), camera_get_view_y(view_get_camera(0)) + 20, 0);
        }
        else if (_charge > 1 && (_charge / _chargemax) >= i)
        {
            draw_set_color(global.palette[(((current_time div 80) % 2) == 0) ? 2 : 10]);
            draw_rectangle((camera_get_view_x(view_get_camera(0)) + 384) - 20 - (32 * (i - 1)), camera_get_view_y(view_get_camera(0)) + 11, (camera_get_view_x(view_get_camera(0)) + 384) - 19 - (32 * (i - 1)) - 26, camera_get_view_y(view_get_camera(0)) + 20, 0);
        }
    }
    
    for (var i = 0; i < penalties[RT]; i++)
        draw_sprite(s22_PenaltyFlag, 0, camera_get_view_x(view_get_camera(0)) + HALF_COURT_X + (i * 24) + 32, camera_get_view_y(view_get_camera(0)) + 198);
    
    for (var i = 0; i < penalties[LT]; i++)
        draw_sprite(s22_PenaltyFlag, 0, (camera_get_view_x(view_get_camera(0)) + HALF_COURT_X) - (i * 24) - 48, camera_get_view_y(view_get_camera(0)) + 198);
    
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_text(camera_get_view_x(view_get_camera(0)) + 144 + 16, camera_get_view_y(view_get_camera(0)) + 10, string(points[LT]));
    draw_text(camera_get_view_x(view_get_camera(0)) + 208 + 16, camera_get_view_y(view_get_camera(0)) + 10, string(points[RT]));
    draw_set_halign(fa_left);
    
    if (global.g22_timeActive)
    {
        scrSetFont(global.fontTall);
        scrDrawTextCentered(string(matchTime div 60), camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 4, 8, 384);
    }
    
    mashTimer++;
    
    with (o22__Player)
    {
        if (state == STATE_BALL_DEADLOCK)
        {
            if (team == LT && !ai)
                draw_sprite(s22_ButtonMash, floor(other.mashTimer / 5) % 2, camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 176);
            else if (team == RT && !ai)
                draw_sprite(s22_ButtonMash, floor(other.mashTimer / 5) % 2, camera_get_view_x(view_get_camera(0)) + 352, camera_get_view_y(view_get_camera(0)) + 176);
        }
    }
    
    if (state == STATE_MATCH_OVER)
    {
        if (substate == 2)
        {
            draw_clear_alpha(c_black, 1);
        }
        else
        {
            var str = "";
            
            if (winner == LT)
            {
                str = o22_PlayerL.name;
                
                if (numPlayers == 4)
                    str = scrString("team") + " " + str;
                
                str = scrStringVal("x_wins", str);
            }
            else if (winner == RT)
            {
                str = o22_PlayerR.name;
                
                if (numPlayers == 4)
                    str = scrString("team") + " " + str;
                
                str = scrStringVal("x_wins", str);
            }
            else
            {
                str = scrString("shameful_tie");
            }
            
            if (global.language == global.LANG_JAPANESE && numPlayers == 4)
                str = string_even(str, 2);
            else
                str = string_even(str, 3);
            
            draw_text_centered(camera_get_view_x(view_get_camera(0)) + 192, (camera_get_view_y(view_get_camera(0)) + 108) - 8, str, 8);
        }
    }
}
else if (state == STATE_GAME_OVER)
{
    if (substate == 0 || substate == 3)
    {
        draw_clear_alpha(c_black, 1);
    }
    else
    {
        scrSetFont(global.fontTall);
        
        if (metaCount >= 1800)
            draw_text_ce(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 32, scrStringManual("game_meta_message_22", 0), 4);
        else
            scrStringDrawCE(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 32, "game_over", 4);
        
        if (substate >= 2 && sel == 0)
        {
            if (o22_PlayerL.num == 0)
                draw_sprite(s22_KotaroWin, 0, camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108);
            else if (o22_PlayerL.num == 1)
                draw_sprite(s22_NaokoWin, 0, camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108);
            else if (o22_PlayerL.num == 2)
                draw_sprite(s22_AkechiWin, 0, camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108);
            else if (o22_PlayerL.num == 3)
                draw_sprite(s22_RaizoWin, 0, camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108);
            else if (o22_PlayerL.num == 4)
                draw_sprite(s22_NinjaWin, 0, camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108);
            else if (o22_PlayerL.num == 5)
                draw_sprite(s22_YamadaWin, 0, camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108);
            
            if (numPlayers == 4)
            {
                if (o22_PlayerL2.num == 0)
                    draw_sprite(s22_KotaroWin, 0, camera_get_view_x(view_get_camera(0)) + 192 + 32, camera_get_view_y(view_get_camera(0)) + 108);
                else if (o22_PlayerL2.num == 1)
                    draw_sprite(s22_NaokoWin, 0, camera_get_view_x(view_get_camera(0)) + 192 + 32, camera_get_view_y(view_get_camera(0)) + 108);
                else if (o22_PlayerL2.num == 2)
                    draw_sprite(s22_AkechiWin, 0, camera_get_view_x(view_get_camera(0)) + 192 + 32, camera_get_view_y(view_get_camera(0)) + 108);
                else if (o22_PlayerL2.num == 3)
                    draw_sprite(s22_RaizoWin, 0, camera_get_view_x(view_get_camera(0)) + 192 + 32, camera_get_view_y(view_get_camera(0)) + 108);
                else if (o22_PlayerL2.num == 4)
                    draw_sprite(s22_NinjaWin, 0, camera_get_view_x(view_get_camera(0)) + 192 + 32, camera_get_view_y(view_get_camera(0)) + 108);
                else if (o22_PlayerL2.num == 5)
                    draw_sprite(s22_YamadaWin, 0, camera_get_view_x(view_get_camera(0)) + 192 + 32, camera_get_view_y(view_get_camera(0)) + 108);
            }
        }
        else
        {
            if (o22_PlayerL.num == 0)
                draw_sprite(s22_KotaroLose, 0, camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108);
            else if (o22_PlayerL.num == 1)
                draw_sprite(s22_NaokoLose, 0, camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108);
            else if (o22_PlayerL.num == 2)
                draw_sprite(s22_AkechiLose, 0, camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108);
            else if (o22_PlayerL.num == 3)
                draw_sprite(s22_RaizoLose, 0, camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108);
            else if (o22_PlayerL.num == 4)
                draw_sprite(s22_NinjaLose, 0, camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108);
            else if (o22_PlayerL.num == 5)
                draw_sprite(s22_YamadaLose, 0, camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108);
            
            if (numPlayers == 4)
            {
                if (o22_PlayerL2.num == 0)
                    draw_sprite(s22_KotaroLose, 0, camera_get_view_x(view_get_camera(0)) + 192 + 32, camera_get_view_y(view_get_camera(0)) + 108);
                else if (o22_PlayerL2.num == 1)
                    draw_sprite(s22_NaokoLose, 0, camera_get_view_x(view_get_camera(0)) + 192 + 32, camera_get_view_y(view_get_camera(0)) + 108);
                else if (o22_PlayerL2.num == 2)
                    draw_sprite(s22_AkechiLose, 0, camera_get_view_x(view_get_camera(0)) + 192 + 32, camera_get_view_y(view_get_camera(0)) + 108);
                else if (o22_PlayerL2.num == 3)
                    draw_sprite(s22_RaizoLose, 0, camera_get_view_x(view_get_camera(0)) + 192 + 32, camera_get_view_y(view_get_camera(0)) + 108);
                else if (o22_PlayerL2.num == 4)
                    draw_sprite(s22_NinjaLose, 0, camera_get_view_x(view_get_camera(0)) + 192 + 32, camera_get_view_y(view_get_camera(0)) + 108);
                else if (o22_PlayerL2.num == 5)
                    draw_sprite(s22_YamadaLose, 0, camera_get_view_x(view_get_camera(0)) + 192 + 32, camera_get_view_y(view_get_camera(0)) + 108);
            }
        }
        
        scrSetFont(global.fontDefault);
        
        if (substate == 1)
        {
            if (sel == 0)
                draw_sprite(s22_MenuSword, 0, (camera_get_view_x(view_get_camera(0)) + 192) - 80, camera_get_view_y(view_get_camera(0)) + 108 + 32);
            else
                draw_sprite(s22_MenuSword, 0, (camera_get_view_x(view_get_camera(0)) + 192) - 80, camera_get_view_y(view_get_camera(0)) + 108 + 32 + 16);
            
            scrStringDraw(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108 + 32, "continue");
            scrStringDraw(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108 + 32 + 16, "end");
        }
        else if (substate >= 2 && (miscCount % 3) == 0)
        {
            if (sel == 0)
                draw_sprite(s22_MenuSword, 0, (camera_get_view_x(view_get_camera(0)) + 192) - 80, camera_get_view_y(view_get_camera(0)) + 108 + 32);
            else
                draw_sprite(s22_MenuSword, 0, (camera_get_view_x(view_get_camera(0)) + 192) - 80, camera_get_view_y(view_get_camera(0)) + 108 + 32 + 16);
            
            if (sel == 0)
                scrStringDraw(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108 + 32, "continue");
            else
                scrStringDraw(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108 + 32 + 16, "end");
        }
    }
}
else if (state == STATE_VICTORY)
{
    if (substate == 1)
    {
        scrSetFont(global.fontFancyShort);
        var _text = "";
        
        with (o22_PlayerL)
        {
            _text = winStory;
            break;
        }
        
        if (numPlayers == 4)
        {
            var spacer = global.CARRIAGE_RETURN + global.CARRIAGE_RETURN;
            _text = scrString("doubles_1") + spacer + scrString("doubles_2") + spacer + scrString("doubles_3") + spacer + scrString("doubles_4");
        }
        
        draw_set_color(global.palette[19]);
        draw_text_ext(camera_get_view_x(view_get_camera(0)) + 128, camera_get_view_y(view_get_camera(0)) + 49, _text, 8, 250);
        draw_set_color(global.palette[0]);
        scrSetFont(global.fontDefault);
    }
}
