var _dotmx = camera_get_view_x(view_get_camera(0)) + 112;
var _dotmy = camera_get_view_y(view_get_camera(0)) + 172;

if (mode == DM_OFF || t == -1)
{
    ball = false;
    exit;
}

var _time = 0;

switch (mode)
{
    case DM_SHOT_CHARGE:
        with (o23_Ball)
        {
            if (myTurn)
            {
                if (tOverload >= 60 && other.blink >= 3)
                    break;
                
                var i = 0;
                
                while (i < shotCharge)
                {
                    var _xd = _dotmx + (160 * i);
                    var _ibar;
                    
                    if (i < 0.3)
                        _ibar = 0;
                    else if (i < 0.4)
                        _ibar = 1;
                    else if (i < 0.45)
                        _ibar = 2;
                    else if (i < 0.5)
                        _ibar = 3;
                    else if (i < 0.6)
                        _ibar = 4;
                    else
                        _ibar = 5;
                    
                    draw_sprite(s23_DMpower, _ibar, _xd, _dotmy + 4);
                    i += 0.05;
                }
            }
        }
        
        break;
    
    case DM_HOLE_IN_ONE:
        _time = 1 - (t / 100);
        draw_sprite_part(s23_DMholeinone, 1, 0, lerp(40, 0, min(_time * 4, 1)), 160, 20, _dotmx, _dotmy);
        draw_sprite_part(s23_DMholeinone, 2, 0, lerp(40, 0, min((_time * 4) - 0.5, 1)), 160, 20, _dotmx, _dotmy);
        draw_sprite_part(s23_DMholeinone, 4, 0, lerp(80, -80, (_time * 4) - 1.5), 160, 40, _dotmx, _dotmy);
        
        if (_time > 0.6 && blink < 3)
            draw_sprite_ext(s23_DMholeinone, 3, _dotmx, _dotmy, 1, 1, 0, c_white, 1);
        
        if (t == 2)
            generalTimer = 60;
        
        if (t <= 1)
        {
            t = 1;
            generalTimer = approach(generalTimer, -60, 1);
            draw_sprite_part(s23_DMfaces, face, -60 - max(generalTimer, 0), 16, 160, 40, _dotmx, _dotmy);
            
            if (generalTimer == -60)
                t = 0;
        }
        else
        {
            draw_sprite(s23_DMholeinone, 0, _dotmx, _dotmy);
        }
        
        break;
    
    case DM_PIT:
        _time = 1 - (t / 34);
        draw_sprite(s23_DMhole, lerp(0, 6, _time), _dotmx, _dotmy);
        break;
    
    case DM_FLAMING:
        draw_sprite(s23_DMflaming, 60 - t, _dotmx, _dotmy);
        break;
    
    case DM_DROWN:
        _time = 1 - (t / 60);
        
        if (t > 10 || (t % 2) == 0)
        {
            draw_sprite(s23_DMhole, lerp(0, 6, min(1, _time * 2)), _dotmx, _dotmy);
            
            if (_time > 0.5)
                draw_sprite(s23_DMdrown, lerp(0, 8, (_time * 1.5) - 0.5), _dotmx, _dotmy);
        }
        
        break;
    
    case DM_SAND:
        draw_sprite(s23_DMsand, 0, _dotmx, _dotmy);
        
        if ((ball_y + 40) >= 0)
            draw_sprite_part(s23_DMsand, 1, 0, ball_settle - ball_y, 160, clamp(ball_y + 40, 0, 40), _dotmx, _dotmy);
        
        break;
    
    case DM_PLAYER_READY:
        var tt = max(t - 60, 0);
        var l = clamp((tt * tt) / 2 / 1000, 0, 1);
        
        if (o23_Mas.state == 10)
            t = max(t, 60);
        
        if (t > 60 || (t % 4) < (t div 10))
        {
            for (var i = 0; i < 20; i += 2)
            {
                if ((i % 4) == 0)
                    draw_sprite_part(s23_DMplayerready, player, max(t - 60, 0) * 3, i, 160, 2, _dotmx, _dotmy + i);
                else
                    draw_sprite_part(s23_DMplayerready, player, 0, i, 160 - (l * 180), 2, _dotmx + (l * 180), _dotmy + i);
            }
            
            draw_sprite_part(s23_DMplayerready, player, l * 180, 20, 160, 20, _dotmx, _dotmy + 20);
        }
        
        break;
    
    case DM_PRESS_BUTTON:
        draw_sprite(s23_DMpressbutton, t div 30, _dotmx, _dotmy);
        break;
    
    case DM_UFO:
        var _t = t;
        var _x1 = abs(clamp(_t - 42, -42, 0));
        var _x2 = clamp((_t + 2) - 160, 0, 42);
        draw_sprite_part(s23_DMufo, (t div 10) % 8, _x1, 0, 42 - _x2, 40, _dotmx + max(_t - 40, 0), _dotmy);
        break;
    
    case DM_STAGE_INTRO:
    case DM_META_MESSAGE:
        if (t == 199)
        {
            scrSetFont(global.fontDotMatrix);
            var _dm_w = 2;
            
            for (var i = 1; i <= string_length(stageName); i++)
            {
                var _char = string_char_at(stageName, i);
                
                if (_char == "'")
                    _dm_w += char_width_apostrophe;
                else if (_char == "1")
                    _dm_w += char_width_number_one;
                else if (_char == "I" || _char == "Ì" || _char == "Í" || _char == "Î" || _char == "Ï")
                    _dm_w += char_width_letter_I;
                else
                    _dm_w += char_width_default;
            }
            
            surf = surface_create(_dm_w, 40);
            surface_set_target(surf);
            draw_clear_alpha(c_black, 0);
            var _char_x = 2;
            
            for (var i = 1; i <= string_length(stageName); i++)
            {
                var _char = string_char_at(stageName, i);
                draw_text(_char_x, 10, _char);
                
                if (_char == "'")
                    _char_x += char_width_apostrophe;
                else if (_char == "1")
                    _char_x += char_width_number_one;
                else if (_char == "I" || _char == "Ì" || _char == "Í" || _char == "Î" || _char == "Ï")
                    _char_x += char_width_letter_I;
                else
                    _char_x += char_width_default;
            }
            
            surface_reset_target();
            scrSetFont(global.fontDefault);
        }
        else if (t == 1)
        {
            surface_free(surf);
            surf = -1;
        }
        else if ((t > 50 || (t % 5) < 3) && t < 200)
        {
            if (surface_exists(surf))
            {
                var _a = clamp(lerp(_dotmx - surface_get_width(surf), _dotmx, t / 150), (_dotmx - surface_get_width(surf)) + 160, _dotmx);
                var _x = 0;
                var _xx = surface_get_width(surf) - 160;
                
                if (surface_get_width(surf) <= 160)
                {
                    _x += ((160 - surface_get_width(surf)) / 2);
                    _xx = 0;
                }
                
                draw_surface_part(surf, floor(min(_xx, lerp(surface_get_width(surf), 0, clamp(t / 150, 0, 1))) / 2) * 2, 0, 160, 40, _dotmx + _x, _dotmy);
            }
        }
        
        break;
    
    default:
        if (blink < 3)
            draw_sprite(s[mode], 0, _dotmx, _dotmy);
        
        break;
}

draw_sprite(s23_DMgrid, 0, _dotmx, _dotmy);
