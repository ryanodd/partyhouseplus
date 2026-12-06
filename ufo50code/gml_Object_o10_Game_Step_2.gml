var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (state == 2)
{
    var update_text = function(arg0)
    {
        var _str;
        
        if (baseState == 1)
        {
            var _item_index = itemSelect + 3;
            _str = string_line_breaks(item_description[_item_index], 32, 3);
        }
        else if (arg0)
        {
            _str = scrStringSplit("base_return_summary", 32, 3);
        }
        else
        {
            _str = scrStringSplit("base_nogear_summary", 32, 3);
        }
        
        return _str;
    };
    
    with (o10_eBossShark)
    {
        x = xstart;
        y = ystart;
    }
    
    scrGetInput(0);
    var _hasitems = false;
    
    if (!base_init)
    {
        mute(sfx_text_loop00a);
        scrSfx(sfx_navi05, 5);
        
        for (var i = 0; i < _itemCount; i++)
        {
            var _item_index = i + 3;
            
            switch (_item_index)
            {
                case UnknownEnum.Value_3:
                    _spr[i] = has_missileSys;
                    break;
                
                case UnknownEnum.Value_4:
                    _spr[i] = has_radarSys;
                    break;
                
                case UnknownEnum.Value_5:
                    _spr[i] = has_busterSys;
                    break;
                
                case UnknownEnum.Value_6:
                    _spr[i] = has_chargeSys;
                    break;
                
                case UnknownEnum.Value_7:
                    _spr[i] = has_fuelSys;
                    break;
                
                case UnknownEnum.Value_8:
                    _spr[i] = has_armorSys;
                    break;
                
                case UnknownEnum.Value_9:
                    _spr[i] = has_boostSys;
                    break;
                
                case UnknownEnum.Value_10:
                    _spr[i] = has_lightSys;
                    break;
                
                case UnknownEnum.Value_11:
                    _spr[i] = has_drillSys;
                    break;
                
                case UnknownEnum.Value_12:
                    _spr[i] = has_aimSys;
                    break;
                
                default:
                    _spr[i] = false;
            }
            
            _name[i] = item_name[_item_index];
            _desc[i] = item_sub_description[_item_index];
            
            if (!_hasitems && _spr[i])
            {
                itemSelect = i;
                _hasitems = true;
            }
        }
        
        str_equipment_choose = scrStringVal("equipment_choose", floor(itemCapacity));
        
        if (_hasitems)
            baseState = 1;
        else
            baseState = 2;
        
        base_text_main = update_text(_hasitems);
        base_init = true;
        
        if (base_delay_frame)
        {
            base_delay_frame = false;
            exit;
        }
    }
    
    _hasitems = has_missileSys || has_radarSys || has_busterSys || has_chargeSys || has_fuelSys || has_boostSys || has_armorSys || has_lightSys || has_drillSys || has_aimSys;
    
    if (baseState == 1)
    {
        var _prselect = itemSelect;
        
        if (pressLeft)
        {
            repeat (_rowSize)
            {
                itemSelect = max(itemSelect - 1, (itemSelect div _rowSize) * _rowSize);
                
                if (_spr[itemSelect])
                    break;
            }
            
            if (!_spr[itemSelect])
                itemSelect = _prselect;
        }
        
        if (pressRight && itemSelect < (_itemCount - 1))
        {
            repeat (_rowSize)
            {
                itemSelect = min(itemSelect + 1, ((itemSelect div _rowSize) * _rowSize) + (_rowSize - 1));
                
                if (_spr[itemSelect])
                    break;
            }
            
            if (!_spr[itemSelect])
                itemSelect = _prselect;
        }
        
        if (pressDown)
        {
            var _l = 0;
            
            if (itemSelect < (_itemCount - _rowSize))
                itemSelect = min(itemSelect + _rowSize, _itemCount - 1);
            
            if (!_spr[itemSelect])
            {
                repeat (_rowSize * 2)
                {
                    itemSelect = clamp(_rowSize + (_prselect + _l), _rowSize, _rowSize + (_rowSize - 1));
                    
                    if (_spr[itemSelect])
                        break;
                    
                    if (sign(_l) <= 0)
                        _l = abs(_l) + 1;
                    else
                        _l *= -1;
                }
            }
            
            if (!_spr[itemSelect])
                itemSelect = _prselect;
            
            if (itemSelect == _prselect)
                baseState = 2;
        }
        
        if (pressUp)
        {
            var _l = 0;
            
            if (itemSelect >= _rowSize)
                itemSelect = max(itemSelect - _rowSize, 0);
            
            if (_spr[itemSelect] == false)
            {
                repeat (_rowSize * 2)
                {
                    itemSelect = clamp((_prselect - 6) + _l, 0, _rowSize - 1);
                    
                    if (_spr[itemSelect])
                        break;
                    
                    if (sign(_l) <= 0)
                        _l = abs(_l) + 1;
                    else
                        _l *= -1;
                }
            }
            
            if (!_spr[itemSelect])
                itemSelect = _prselect;
        }
        
        if (_prselect != itemSelect || baseState == 2)
        {
            scrSfx(sfx_navi05, 10);
            base_text_main = update_text(_hasitems);
        }
    }
    
    if (baseState == 1)
    {
        if (fire2pressed)
        {
            if (_spr[itemSelect])
            {
                var _remove = false;
                var n = min(array_length(itemEquip), floor(itemCapacity));
                
                for (var i = 0; i < n; i++)
                {
                    if (itemEquip[i] == (itemSelect + 3))
                    {
                        mute(sfx_switch02);
                        scrSfx(sfx_deselect01, 15);
                        itemEquip[i] = -1;
                        _remove = true;
                    }
                }
                
                if (!_remove)
                {
                    n = min(array_length(itemEquip), floor(itemCapacity));
                    
                    for (var i = 0; i < n; i++)
                    {
                        if (itemEquip[i] == -1)
                        {
                            mute(sfx_deselect01);
                            scrSfx(sfx_switch02, 15);
                            itemEquip[i] = itemSelect + 3;
                            _remove = true;
                            break;
                        }
                    }
                    
                    if (!_remove)
                        scrSfx(sfx_nope01, 14);
                }
            }
        }
        else if (fire1pressed)
        {
            baseState = 2;
            base_text_main = update_text(_hasitems);
        }
    }
    else if (baseState == 2)
    {
        if (pressUp)
        {
            if (_hasitems)
            {
                scrSfx(sfx_navi05, 10);
                baseState = 1;
                base_text_main = update_text(_hasitems);
            }
            else
            {
                scrSfx(sfx_nope01, 10);
            }
        }
        
        if (fire2pressed)
        {
            scrSfx(sfx_transition06, 50);
            state = 0;
            base_init = false;
            carry = [];
            missileSys = false;
            radarSys = false;
            busterSys = false;
            chargeSys = false;
            fuelSys = false;
            boostSys = false;
            drillSys = false;
            lightSys = false;
            aimSys = false;
            armorSys = 0;
            currArmor = 0;
            fuelMax = 1000;
            
            for (var i = 0; i < floor(itemCapacity); i++)
            {
                switch (itemEquip[i])
                {
                    case UnknownEnum.Value_3:
                        missileSys = true;
                        break;
                    
                    case UnknownEnum.Value_4:
                        radarSys = true;
                        break;
                    
                    case UnknownEnum.Value_5:
                        busterSys = true;
                        break;
                    
                    case UnknownEnum.Value_6:
                        break;
                    
                    case UnknownEnum.Value_7:
                        fuelSys = true;
                        break;
                    
                    case UnknownEnum.Value_8:
                        armorSys = 3;
                        currArmor = 3;
                        break;
                    
                    case UnknownEnum.Value_9:
                        boostSys = true;
                        break;
                    
                    case UnknownEnum.Value_10:
                        lightSys = true;
                        break;
                    
                    case UnknownEnum.Value_11:
                        drillSys = true;
                        break;
                    
                    case UnknownEnum.Value_12:
                        aimSys = true;
                        break;
                }
            }
            
            with (o10_Base)
            {
                if (scrOnScreenEx(0))
                    saveGame = 2;
            }
        }
    }
}

if (spawnBosses && scrTransitionDone())
{
    bossCount = 0;
    boss = -4;
    
    switch (room)
    {
        case rm10_SubHunt:
            scr10_ResetBosses(0);
            break;
        
        case rm10_SubHunt2:
            scr10_ResetBosses(1);
            break;
        
        case rm10_SubHunt3:
            scr10_ResetBosses(2);
            break;
    }
    
    spawnBosses = false;
}

if (global.g10_bosslightExists || instance_exists(oTransition))
{
    if (_xview < 0)
    {
        _xview = 0;
        set_xview(_xview);
    }
    
    if (_yview < 0)
    {
        _yview = 0;
        set_yview(_yview);
    }
    
    exit;
}

with (o10_Player)
{
    x = clamp(x, 16, room_width - 16);
    var _bufferx = 48;
    var _buffery = 32;
    var _centerx = x - 192;
    var _centery = y - 108;
    var _x1 = x + lerp(64, -64, faceLeft);
    var _x2 = x + lerp(64, -64, -faceLeft);
    var _y1 = y - 16;
    var _y2 = y + 16;
    var _xoffset = 0;
    
    if (!(collision_line(x, y, _x1, _y1, obj_floor, false, false) && collision_line(x, y, _x1, _y2, obj_floor, false, false) && collision_line(x, y, _x2, _y1, obj_floor, false, false) && collision_line(x, y, _x2, _y2, obj_floor, false, false)))
        _xoffset = lerp(32, -32, faceLeft);
    
    var _xScreenCenter = _xview + 192;
    var _yScreenCenter = _yview + 108;
    
    if (x < (_xScreenCenter - _bufferx))
        _xview = _centerx + _bufferx;
    else if (x > (_xScreenCenter + _bufferx))
        _xview = _centerx - _bufferx;
    else
        _xview = lerp(_xview, _centerx + _xoffset, 0.02);
    
    if (y < (_yScreenCenter - _buffery))
        _yview = _centery + _buffery;
    else if (y > (_yScreenCenter + _buffery))
        _yview = _centery - _buffery;
    else
        _yview = lerp(_yview, _centery, 0.2);
}

_xview = round(_xview);
_yview = round(_yview);
_xview = clamp(_xview, 0, room_width - 384);
_yview = clamp(_yview, 0, room_height - 216);
set_view(_xview, _yview);

enum UnknownEnum
{
    Value_3 = 3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_8,
    Value_9,
    Value_10,
    Value_11,
    Value_12
}
