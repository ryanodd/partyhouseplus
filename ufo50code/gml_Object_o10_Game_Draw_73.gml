if (instance_exists(oTransition) || spawnBosses || state == -100 || state == -99 || state > 100)
    exit;

var _xview = floor(camera_get_view_x(view_get_camera(0)));
var _yview = floor(camera_get_view_y(view_get_camera(0)));
var _uix = _xview;
var _uiy = _yview;
var _uiw = _uix + 384;
var _uih = _uiy + 216;
draw_sprite(s10_hudMain, 0, _uix + 8, _uiy + 8);

if (currFuel > currFuelLerp && fuelTanks >= fuelTanksLerp)
{
    currFuelLerp = max(lerp(currFuelLerp, currFuel, 0.2), approach(currFuelLerp, currFuel, 10));
    
    if (ceil(currFuelLerp) >= fuelMax && fuelTanksLerp <= fuelTanks)
    {
        fuelTanksLerp += 1;
        currFuelLerp = 0;
    }
}
else
{
    currFuelLerp = lerp(currFuelLerp, currFuel, 0.2);
    
    if (fuelTanks < fuelTanksLerp)
    {
        fuelTanksLerp = fuelTanks;
        currFuelLerp = fuelMax;
    }
}

for (var i = 0; i < fuelTanksMax; i++)
{
    if ((i + 1) > fuelTanksLerp && (i + 1) <= fuelTanksMax)
    {
        draw_sprite(s10_hudFuel2, 0, _uix + 8, _uiy + 8 + 48 + (8 * min(i, 17)));
    }
    else if ((i + 1) == fuelTanksLerp)
    {
        if (i < 17)
        {
            draw_sprite(s10_hudFuel2, 0, _uix + 8, _uiy + 8 + 48 + (8 * (i % 17)));
            var xdraw = ceil((20 * (currFuelLerp / fuelMax)) / 2) * 2;
            
            if (fuelSys)
                draw_sprite_part(s10_hudFuel2, 4, 6, 0, xdraw, 8, _uix + 14, _uiy + 8 + 48 + (8 * (i % 17)));
            else
                draw_sprite_part(s10_hudFuel2, 1, 6, 0, xdraw, 8, _uix + 14, _uiy + 8 + 48 + (8 * (i % 17)));
        }
        else
        {
            draw_sprite_part(s10_hudFuel2, 3, 6, 0, 20 * (currFuelLerp / fuelMax), 8, _uix + 14, _uiy + 8 + 48 + (8 * (i % 17)));
        }
    }
    else if (i < 17)
    {
        if (fuelSys)
            draw_sprite(s10_hudFuel2, 4, _uix + 8, _uiy + 8 + 48 + (8 * (i % 17)));
        else
            draw_sprite(s10_hudFuel2, 1, _uix + 8, _uiy + 8 + 48 + (8 * (i % 17)));
    }
    else
    {
        draw_sprite(s10_hudFuel2, 3, _uix + 8, _uiy + 8 + 48 + (8 * (i % 17)));
    }
}

draw_sprite(s10_hudFuel2, 2, _uix + 8, _uiy + 8 + 48 + (8 * min(fuelTanksMax, 17)));

for (var i = 0; i < 4; i++)
{
    if (itemEquip[i] != -1)
    {
        if (itemEquip[i] == UnknownEnum.Value_8)
        {
            if (currArmor > 0 && !global.textboxExists)
            {
                var a = currArmor - 1;
                
                while (a > 0)
                {
                    draw_sprite(s10_ArmorPiece, 0, _uix + 52 + (4 * a), _uiy + 50 + (16 * i));
                    a--;
                }
                
                draw_sprite(s10_Items, itemEquip[i], _uix + 40, _uiy + 40 + (16 * i));
            }
            else
            {
                draw_sprite(s10_ItemsDarker, itemEquip[i], _uix + 40, _uiy + 40 + (16 * i));
            }
        }
        else if (itemEquip[i] == UnknownEnum.Value_6)
        {
            var _hasCharge = 0;
            
            with (o10_DepthCharge)
            {
                if (collected == 1)
                {
                    if (!global.textboxExists)
                        draw_sprite(s10_shotCharge, 0, _uix + 52 + 8, _uiy + 44 + (16 * i) + (8 * _hasCharge));
                    
                    _hasCharge++;
                }
            }
            
            if (_hasCharge > 0)
                draw_sprite(s10_Items, itemEquip[i], _uix + 40, _uiy + 40 + (16 * i));
            else
                draw_sprite(s10_ItemsDarker, itemEquip[i], _uix + 40, _uiy + 40 + (16 * i));
        }
        else if (itemEquip[i] == UnknownEnum.Value_10)
        {
            if (room == rm10_SubHunt3)
                draw_sprite(s10_Items, itemEquip[i], _uix + 40, _uiy + 40 + (16 * i));
            else
                draw_sprite(s10_ItemsDarker, itemEquip[i], _uix + 40, _uiy + 40 + (16 * i));
        }
        else
        {
            draw_sprite(s10_Items, itemEquip[i], _uix + 40, _uiy + 40 + (16 * i));
        }
    }
}

if (global.cheatID == 2)
    boss = -4;

if (boss != -4 && state != 2 && !global.textboxExists && currFuel > 0)
{
    var _bosshp_y = _uiy + 184;
    var _bosshp_x = (_uix + 192) - 128;
    
    if (instance_exists(boss))
    {
        draw_text(_bosshp_x, _bosshp_y - 8, boss.name);
        var _bossTankSize = boss.hpMax / 50;
        var _bossTanks = ceil(boss.hp / _bossTankSize);
        
        for (var i = 0; i < 50; i++)
        {
            var _s;
            
            if ((i + 1) > _bossTanks && (i + 1) <= 50)
                _s = s10_hudEmpty;
            else
                _s = s10_hudFuel;
            
            draw_sprite(_s, 0, _bosshp_x + (i * 4), _bosshp_y);
        }
    }
    else
    {
        boss = -4;
    }
}

var _dialog_x = _uix + 64;
var _dialog_y = _uiy + 196;
var _dialog_dequeue = false;

if (dialog_curr[0] != "" && !global.textboxExists && state != 2 && currFuel > 0)
{
    draw_set_color(global.palette[24]);
    draw_rectangle(_dialog_x, _dialog_y, _dialog_x + 255, _dialog_y + 15, 0);
    draw_set_color(global.palette[0]);
    draw_sprite(s10_DrFaces, dialog_face, _dialog_x, _dialog_y);
    draw_text(_dialog_x + 16, _dialog_y, string_copy(dialog_curr[0], 1, dialog_time));
    draw_text(_dialog_x + 16, _dialog_y + 8, string_copy(dialog_curr[1], 1, dialog_time - 30));
    
    if (ds_queue_size(dialog_queue) < 3)
        dialog_time += 1;
    else
        dialog_time += clamp(ds_queue_size(dialog_queue) - 1, 2, 5);
    
    if (dialog_time > (dialog_duration + string_length(dialog_curr[0]) + string_length(dialog_curr[1])))
    {
        _dialog_dequeue = true;
        dialog_time = 0;
    }
}

if (ds_queue_size(dialog_queue) > 0 && dialog_curr[0] == "")
{
    _dialog_dequeue = true;
}
else if (_dialog_dequeue && ds_queue_size(dialog_queue) == 0)
{
    _dialog_dequeue = false;
    dialog_curr[0] = "";
    dialog_curr[1] = "";
    dialog_time = 0;
}

if (_dialog_dequeue)
{
    var _arr = ds_queue_dequeue(dialog_queue);
    dialog_curr[0] = _arr[0];
    dialog_curr[1] = _arr[1];
    dialog_face = _arr[2];
    dialog_duration = _arr[3];
}

if (!spawnBosses)
{
    var _increment = 30;
    
    if (radarSys)
    {
        for (var i = 0; i < 360; i += _increment)
        {
            if (i >= 80 && i <= 100)
                continue;
            
            if (i >= 260 && i <= 280)
                continue;
            
            var _dir = round(i / _increment) * _increment;
            var _x = round(_uix + 23 + lengthdir_x(12, _dir));
            var _y = round(_uiy + 23 + lengthdir_y(12, _dir));
            draw_circle_color(_x, _y, 1.5, global.palette[8], global.palette[8], true);
            draw_circle_color(_x, _y - 1, 2, global.palette[21], global.palette[21], false);
            draw_circle_color(_x, _y, 1.5, c_black, c_black, false);
        }
    }
    
    draw_sprite(s10_RadarBlips, 0, _uix + 24, _uiy + 24);
    draw_set_color(global.palette[9]);
    
    with (o10__Enemy)
    {
        if (!boss)
            continue;
        
        var _dist = point_distance(x, y, _uix + 192, _uiy + 108);
        var _dir = point_direction(_uix + 192, _uiy + 108, x, y);
        
        if (_dist < (420 - (!other.radarSys * 100)))
            draw_circle(round(_uix + 23 + lengthdir_x(min(_dist * 0.05, 8), _dir)), round(_uiy + 23 + lengthdir_y(min(_dist * 0.05, 8), _dir)), (1 + boss) - (_dist > 300), false);
        else if (other.radarSys)
            draw_circle(round(_uix + 23 + lengthdir_x(12, round(_dir / _increment) * _increment)), round(_uiy + 23 + lengthdir_y(12, round(_dir / _increment) * _increment)), 1.5, false);
    }
    
    draw_set_color(global.palette[5]);
    
    with (o10_FishMom)
    {
        var _dist = point_distance(x, y, _uix + 192, _uiy + 108);
        var _dir = point_direction(_uix + 192, _uiy + 108, x, y);
        
        if (_dist < (420 - (!other.radarSys * 100)))
            draw_circle(round(_uix + 23 + lengthdir_x(min(_dist * 0.05, 8), _dir)), round(_uiy + 23 + lengthdir_y(min(_dist * 0.05, 8), _dir)), 2 - (_dist > 300), false);
        else if (other.radarSys)
            draw_circle(round(_uix + 23 + lengthdir_x(12, round(_dir / _increment) * _increment)), round(_uiy + 23 + lengthdir_y(12, round(_dir / _increment) * _increment)), 1.5, false);
    }
    
    if (radarSys)
    {
        with (o10__Item)
        {
            if (collected != 0)
                continue;
            
            var _dist = point_distance(x, y, _uix + 192, _uiy + 108);
            
            if (_dist < (420 - (!other.radarSys * 210)))
            {
                var _dir = point_direction(_uix + 192, _uiy + 108, x, y);
                draw_circle_color(round(_uix + 24 + lengthdir_x(min(_dist * 0.05, 7 + (_dist > 300)), _dir)), round(_uiy + 24 + lengthdir_y(min(_dist * 0.05, 7 + (_dist > 300)), _dir)), 2 - (_dist > (300 - (!other.radarSys * 100))), global.palette[2], global.palette[2], false);
            }
        }
    }
}

if (state == 2)
{
    var _hasAnyEquipment = has_missileSys || has_radarSys || has_busterSys || has_chargeSys || has_fuelSys || has_boostSys || has_armorSys || has_lightSys || has_drillSys || has_aimSys;
    var _box_x = _uix + 152;
    var _box_y = _uiy + 80;
    scrDrawMenuBorder(_box_x, _box_y, 192, 96);
    scrDrawMenuBorder(_box_x + 64 + 64, _box_y + 96, 64, 32);
    scrDrawMenuBorder(_box_x - 96, _box_y - 64, 288, 64);
    draw_sprite(s10_DrProfile, 0, _box_x - 96, _box_y);
    
    for (var i = 0; i < 3; i++)
        scrDrawTextInput((_box_x - 96) + 16, (_box_y - 64) + 12 + (16 * i), base_text_main[i], 0, 0, 0);
    
    var _k1 = 16;
    var _k2 = 32;
    draw_sprite(s10_FuelTank, 0, (_box_x + 192) - 32, _box_y + _k1);
    draw_sprite(s10_TorpBoost, 0, (_box_x + 192) - 32, _box_y + _k2);
    
    if (bossWins > 0)
        draw_sprite(s10_BossLight, 0, ((_box_x + 192) - 32) + 8, _box_y + _k2 + 16 + 8);
    
    if (collectedEggs > 0)
        draw_sprite(s10_Egg, 0, (_box_x + 192) - 64, _box_y + _k2 + 16);
    
    draw_set_halign(fa_right);
    scrSetFont(global.fontTall);
    draw_text((_box_x + 200) - 40, _box_y + _k1, string(fuelTanks - 4));
    draw_text((_box_x + 200) - 40, _box_y + _k2, string(torpRange));
    
    if (bossWins > 0)
        draw_text((_box_x + 200) - 40, _box_y + _k2 + 16, string(bossWins));
    
    if (collectedEggs > 0)
        draw_text((_box_x + 200) - 40 - 32, _box_y + _k2 + 16, string(collectedEggs));
    
    draw_set_halign(fa_left);
    draw_text(_box_x + 64 + 64 + 16, _box_y + 96 + 8, str_equipment_done);
    
    if (baseState == 2)
        draw_sprite(s10_MenuHand, 0, (_box_x + 64 + 64) - 15, _box_y + 96 + 9);
    
    scrSetFont(global.fontDefault);
    
    for (var i = 0; i < _itemCount; i += 1)
    {
        if (_spr[i])
        {
            var _eq = false;
            var n = array_length(itemEquip);
            
            for (var f = 0; f < n; f++)
            {
                if (itemEquip[f] == (i + 3))
                    _eq = true;
            }
            
            if (baseState == 1 && i == itemSelect)
                draw_sprite(s10_Items, i + 3, _box_x + 16 + ((i % _rowSize) * 16), ((_box_y + 16 + ((i div _rowSize) * 16)) - (2 * (itemSelect == i))) + (1 * !_eq));
            else if (_hasAnyEquipment)
                draw_sprite(s10_ItemsDarker, i + 3, _box_x + 16 + ((i % _rowSize) * 16), (_box_y + 16 + ((i div _rowSize) * 16)) - (1 * _eq));
            
            if (_eq)
            {
                if (baseState != 1 || i != itemSelect)
                    draw_set_color(global.palette[8]);
                
                draw_text(_box_x + 16 + ((i % _rowSize) * 16), (_box_y + 16 + ((i div _rowSize) * 16) + 9) - (1 * (itemSelect == i)), "E");
                draw_set_color(c_white);
            }
        }
        else if (_hasAnyEquipment)
        {
            draw_sprite(s10_ItemsDarker, 0, _box_x + 16 + ((i % _rowSize) * 16), _box_y + 16 + ((i div _rowSize) * 16));
        }
    }
    
    if (_hasAnyEquipment)
    {
        scrSetFont(global.fontTall);
        var _x = _box_x + 112;
        
        if (itemEquip[0] > 0)
            draw_sprite(s10_Items, itemEquip[0], _x, _box_y + _k1);
        else
            draw_sprite(s10_ItemsDarker, 0, _x, _box_y + _k1);
        
        if (itemEquip[1] > 0)
            draw_sprite(s10_Items, itemEquip[1], _x, _box_y + _k2);
        else
            draw_sprite(s10_ItemsDarker, 0, _x, _box_y + _k2);
        
        _x = _box_x + 112 + 16;
        var _ic = floor(itemCapacity);
        
        if (itemEquip[2] > 0)
            draw_sprite(s10_Items, itemEquip[2], _x, _box_y + _k1);
        else if (_ic > 2)
            draw_sprite(s10_ItemsDarker, 0, _x, _box_y + _k1);
        
        if (itemEquip[3] > 0)
            draw_sprite(s10_Items, itemEquip[3], _x, _box_y + _k2);
        else if (_ic > 3)
            draw_sprite(s10_ItemsDarker, 0, _x, _box_y + _k2);
        
        if (_spr[itemSelect] && baseState == 1)
        {
            draw_text(_box_x + 16, _box_y + 64, _name[itemSelect]);
            scrSetFont(global.fontDefault);
            draw_text_ext(_box_x + 16, _box_y + 80, _desc[itemSelect], 8, 168);
        }
    }
    
    scrSetFont(global.fontDefault);
    
    if (_hasAnyEquipment)
    {
        draw_text(_box_x + 16, _box_y + 8, str_equipment_choose);
        draw_text(_box_x + 112, _box_y + 8, str_equipment_equipped);
    }
}
else
{
    skipFrame = false;
}

if (state == -2)
    draw_clear_alpha(c_black, 1);

if (state == -3)
{
    var _x = _xview + 192;
    var _y = clamp(lerp(_yview + 216 + 48, _yview - 16, gameOverTime / gameOverTimeMax), -48, _yview + 108);
    draw_set_color(global.palette[24]);
    draw_clear_alpha(c_black, 1);
    draw_sprite(s10_PlayerDeadRecover, 0, _x, _y);
    
    if ((gameOverTime / gameOverTimeMax) < 0.5)
        _y = clamp(lerp(_yview - 16, _yview + 216 + 48, gameOverTime / gameOverTimeMax), -48, _yview + 108);
    
    draw_sprite(s10_PlayerDeadCrane, lerp(0, 3, (gameOverTime / gameOverTimeMax) < 0.5), _x, _y);
    draw_sprite(s10_PlayerDeadCrane, 1, _x, _y - 24);
    
    for (var i = 0; i < 216; i += 16)
        draw_sprite(s10_PlayerDeadCrane, 2, _x, _y - 48 - i);
    
    draw_set_color(c_white);
}

if (state > 100)
{
    scrSetFont(global.fontTall);
    scrDrawTextCentered(str_game_win, 0, 100, 8, 384);
    scrSetFont(global.fontDefault);
}

if (false && debugOn)
{
    var k = 0;
    draw_text((_xview + 384) - string_width("GODMODE"), _yview + 8, "GODMODE");
    draw_text(_xview, _yview, $"FUEL: {instance_number(o10__FuelTank)}, TORP: {instance_number(o10__TorpBoost)}");
    draw_text(_xview, _yview + 8, $"EGGS: {eggStored} ({collectedEggs}, {array_length(eggTempArea)})");
    draw_set_color(global.palette[0]);
    
    for (var i = 0; i < array_length(carry); i++)
        draw_text(_xview + 56, _yview + (8 * i) + 16, string("TYPE: {0} [ID: {1}] ({2},{3})", carry[i].item_type, carry[i].item_id, floor(carry[i].x), floor(carry[i].y)));
    
    for (var i = 0; i < 300; i++)
        draw_text(_xview + (8 * i), (_yview + 216) - 16, string(itemsCollected[i]));
    
    with (o10_Player)
        draw_text(x, y, state);
}

enum UnknownEnum
{
    Value_6 = 6,
    Value_8 = 8,
    Value_10 = 10
}
