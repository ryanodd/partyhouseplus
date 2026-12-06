function scr35_PlayerHasItem()
{
    var _inv = ds_map_find_value(o35_Game.myInventory, "ITEM_LIST");
    var _hasItem = false;
    var _itemRemoved = -1;
    
    if (argument_count == 3 && argument[1] == 1)
    {
        if (argument[0] == UnknownEnum.Value_40)
        {
            if (ds_list_find_index(_inv, argument[0]) == -1)
            {
                if (ds_list_size(_inv) < o35_Game.maxInventory)
                    ds_list_add(_inv, argument[0]);
                else
                    return false;
            }
            
            repeat (argument[2])
                o35_Game.gemCount++;
            
            return true;
        }
        else if (argument[0] == UnknownEnum.Value_39)
        {
            if (ds_list_find_index(_inv, argument[0]) == -1)
            {
                if (ds_list_size(_inv) < o35_Game.maxInventory)
                    ds_list_add(_inv, argument[0]);
                else
                    return false;
            }
            
            repeat (argument[2])
                o35_Game.keyCount++;
            
            return true;
        }
        else if (ds_list_size(_inv) < o35_Game.maxInventory || argument[0] == UnknownEnum.Value_12)
        {
            ds_list_add(_inv, argument[0]);
            
            if (argument[0] == UnknownEnum.Value_49)
            {
                with (o35_Game)
                    scrSfx(soundSecret, 70, false);
                
                muteBGM();
                o35_Game.stageCount = 120;
                o35_Game.redCoinReceived = true;
                o35_Game.secret2 = 1;
                scrSaveGame(0);
            }
            
            if (argument[0] == UnknownEnum.Value_12)
            {
                with (o35_Game)
                    scrSfx(soundSecret, 70, false);
                
                muteBGM();
                o35_Game.stageCount = 120;
                o35_Game.secret4 = 1;
                o35_Game.starSwordKnown = true;
                scrSaveGame(0);
            }
            
            return true;
        }
        else
        {
            return false;
        }
    }
    
    for (var i = 0; i < ds_list_size(_inv); i++)
    {
        if (ds_list_find_value(_inv, i) == argument[0])
        {
            _hasItem = true;
            
            if (argument_count == 3 && argument[1] <= 0)
            {
                if (argument[0] == UnknownEnum.Value_40)
                {
                    if (o35_Game.gemCount < argument[2])
                    {
                        _hasItem = false;
                    }
                    else if (argument[1] == -1)
                    {
                        o35_Game.gemCount -= argument[2];
                        
                        if (o35_Game.gemCount <= 0)
                        {
                            ds_list_delete(_inv, i);
                            _itemRemoved = i;
                        }
                    }
                }
                else if (argument[0] == UnknownEnum.Value_39)
                {
                    if (o35_Game.keyCount < argument[2])
                    {
                        _hasItem = false;
                    }
                    else if (argument[1] == -1)
                    {
                        o35_Game.keyCount -= argument[2];
                        
                        if (o35_Game.keyCount <= 0)
                        {
                            ds_list_delete(_inv, i);
                            _itemRemoved = i;
                        }
                    }
                }
                else if (argument[1] == -1)
                {
                    ds_list_delete(_inv, i);
                    _itemRemoved = i;
                }
            }
        }
    }
    
    if (_itemRemoved >= 0)
    {
        var _eq = ds_map_find_value(o35_Game.myInventory, "EQUIPPED_SELECTION");
        
        if (_eq[0] == _itemRemoved)
        {
            ds_map_replace(o35_Game.myInventory, "WEAPON", -1);
            _eq[0] = -1;
        }
        
        if (_eq[1] == _itemRemoved)
        {
            ds_map_replace(o35_Game.myInventory, "ARMOR", -1);
            _eq[1] = -1;
        }
        
        if (_eq[2] == _itemRemoved)
        {
            ds_map_replace(o35_Game.myInventory, "SHIELD", -1);
            _eq[2] = -1;
        }
        
        if (_eq[3] == _itemRemoved)
        {
            ds_map_replace(o35_Game.myInventory, "ACCESSORY", -1);
            _eq[3] = -1;
        }
        
        if (_eq[0] > _itemRemoved)
            _eq[0]--;
        
        if (_eq[1] > _itemRemoved)
            _eq[1]--;
        
        if (_eq[2] > _itemRemoved)
            _eq[2]--;
        
        if (_eq[3] > _itemRemoved)
            _eq[3]--;
        
        ds_map_replace(o35_Game.myInventory, "EQUIPPED_SELECTION", _eq);
    }
    
    return _hasItem;
}

enum UnknownEnum
{
    Value_12 = 12,
    Value_39 = 39,
    Value_40,
    Value_49 = 49
}
