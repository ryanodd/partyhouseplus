if (instance_exists(oCutsceneControl))
    exit;

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
scr35_DrawSpellUI(_xview, _yview);

if (debugOn)
{
    draw_text(_xview + 14, _yview + 2, "DEBUG!");
    
    if (gameState == UnknownEnum.Value_0 || gameState == UnknownEnum.Value_3 || gameState == UnknownEnum.Value_4)
    {
        var _cam = view_camera[0];
        var _vx = camera_get_view_x(_cam);
        var _vy = camera_get_view_y(_cam);
        var _vw = camera_get_view_width(_cam);
        var _vh = camera_get_view_height(_cam);
        draw_set_alpha(0.8);
        draw_set_color(c_dkgray);
        draw_rectangle(_vx + 8, (_vy + _vh) - 24, _vx + 8 + string_width("SHORTCUTS:"), (_vy + _vh) - 32, false);
        draw_rectangle(_vx + 8, (_vy + _vh) - 8, (_vx + _vw) - 8, (_vy + _vh) - 24, false);
        draw_set_alpha(1);
        var _k = -1;
        _vx = _vx + 8;
        _vy = (_vy + _vh) - 32;
        draw_set_color(c_orange);
        _k += 1;
        draw_text(_vx, _vy + (_k * 8), "SHORTCUTS:");
        draw_text((_vx + _vw) - string_width("PRESS SHIFT FOR MORE") - 8, _vy + (_k * 8), "PRESS SHIFT FOR MORE");
        draw_set_color(c_ltgray);
        var _str = "";
        _str += (keyboard_check(vk_shift) ? "[1]:-STATS " : "[1]:+STATS ");
        _str += (keyboard_check(vk_shift) ? " " : "[2]:NEXT FLOOR ");
        _str += (keyboard_check(vk_shift) ? " " : "[3-5]:ITEMS ");
        _str += (keyboard_check(vk_shift) ? " " : " ");
        _k += 1;
        draw_text(_vx + 8, _vy + (_k * 8) + 1, _str);
        _str = "";
        _str += (keyboard_check(vk_shift) ? "[2]:BOSS 1 " : "[6]:RESET INVENTORY ");
        _str += (keyboard_check(vk_shift) ? "[3]:BOSS 2 " : " ");
        _str += (keyboard_check(vk_shift) ? "[4]:BOSS FINAL " : " ");
        _k += 1;
        draw_text(_vx + 8, _vy + (_k * 8) + 1, _str);
        draw_text(_xview + 14, _yview + 32 + 64, $"RKF:{redKnightFavor}:{redKnightEncounters}/4");
        draw_text(_xview + 14, _yview + 32 + 72, $"RKA:{redKnightAngered}");
        draw_text(_xview + 14, _yview + 32 + 80, $"RCR:{redCoinReceived}");
        draw_text(_xview + 14, _yview + 32 + 88, $"WCT:{waitCount}");
        draw_text(_xview + 14, _yview + 32 + 96, $"IND:{inputDelay}");
        var _foeCount = 0;
        draw_text(_xview + 76, _yview + 4, "MOB.NUM:" + string(instance_number(o35__EnemyMap)));
        
        with (o35__EnemyMap)
        {
            draw_text(_xview + 76, _yview + 12 + (8 * _foeCount), "MOB.AGE:" + string(mobAge) + "," + string(mobType));
            _foeCount++;
        }
        
        draw_text(_xview + 324, 64, spawnCount);
    }
    else if (gameState == UnknownEnum.Value_1)
    {
        var _cam = view_camera[0];
        var _vx = camera_get_view_x(_cam);
        var _vy = camera_get_view_y(_cam);
        var _vw = camera_get_view_width(_cam);
        var _vh = camera_get_view_height(_cam);
        draw_set_alpha(0.8);
        draw_set_color(c_dkgray);
        draw_rectangle(_vx + 8, (_vy + _vh) - 16, _vx + 8 + string_width("SHORTCUTS:"), (_vy + _vh) - 24, false);
        draw_rectangle(_vx + 8, (_vy + _vh) - 8, (_vx + _vw) - 8, (_vy + _vh) - 16, false);
        draw_set_alpha(1);
        var _str = "";
        var _k = 0;
        _vx = _vx + 8;
        _vy = (_vy + _vh) - 32;
        draw_set_color(c_orange);
        _k += 1;
        draw_text(_vx, _vy + (_k * 8), "SHORTCUTS:");
        draw_set_color(c_ltgray);
        _str += "[1]:HEAL ";
        _str += "[9]:KILL FOES ";
        _k += 1;
        draw_text(_vx + 8, _vy + (_k * 8) + 1, _str);
        var _foeCount = 0;
        var _foeHPSum = 0;
        
        with (o35_Player)
        {
            draw_text(x, y, downCount);
            draw_text(x - 16, y - 8, leftCount);
            draw_text(x + 16, y - 8, rightCount);
        }
        
        with (o35__Enemy)
        {
            if (inForeground || state == UnknownEnum.Value_7 || state == UnknownEnum.Value_8)
            {
                draw_text(x, y, state);
                draw_text(x, y - 8, string(sprite_index == spriteIntro));
                draw_text(x, y - 16, string(image_index));
                _foeCount += 1;
                
                if (hp > (hpMax * 0.75))
                    _foeHPSum += 1;
                else if (hp > (hpMax * 0.15))
                    _foeHPSum += (hp / hpMax);
            }
        }
        
        draw_text(_xview + 76, _yview + 4, "FOE.COUNT:" + string(_foeCount));
        draw_text(_xview + 76, _yview + 12, "FOE.HPSUM:" + string(_foeHPSum));
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_3 = 3,
    Value_4,
    Value_7 = 7,
    Value_8
}
