function scr35_ItemEquip(arg0, arg1)
{
    var _inv = arg0;
    var __inv = arg1;
    var _interacted = false;
    var _traits = scr35_EquipmentTraits(__inv);
    var _str = scrStringSplit("interaction_prompt", 26, 3);
    var _w = 128;
    var _h = ceil(scrDrawTextBoxGetHeight(_str, 32, 10, 3) / 4) * 4;
    var _x = camera_get_view_x(view_get_camera(0)) + 88;
    var _y = camera_get_view_y(view_get_camera(0)) + 8;
    var _box_y = min(_y + _h + 16 + (10 * interactSelect) + (10 * inventorySelect), 156);
    var _eq = ds_map_find_value(myInventory, "EQUIPPED_SELECTION");
    
    switch (_traits[1])
    {
        case 0:
            _interacted = true;
            
            if (ds_map_find_value(myInventory, "WEAPON") == __inv && _eq[0] == inventorySelect)
            {
                scrDrawTextBoxStringFormat(_x, _box_y, 202, -1, -10, "inventory_popup_wield", _traits[0]);
            }
            else if (_traits[4] > statSTR)
            {
                with (o35_Game)
                    scrSfx(soundUINope, 50);
                
                scrDrawTextBoxStringFormat(_x, _box_y, 202, -1, -10, "inventory_popup_needSTR", _traits[4], _traits[0]);
                gameState = UnknownEnum.Value_4;
            }
            else
            {
                with (o35_Game)
                    scrSfx(soundItemEquip, 50);
                
                scrDrawTextBoxStringFormat(_x, _box_y, 202, -1, -10, "inventory_popup_equip", _traits[0]);
                var _swap = ds_map_find_value(myInventory, "WEAPON");
                var _swap_for = ds_list_find_value(_inv, inventorySelect);
                gameState = UnknownEnum.Value_4;
                moved = true;
                
                if (_swap_for == UnknownEnum.Value_13 && !starSwordKnown)
                {
                    with (o35_Game)
                        scrSfx(soundSecretFake, 70, false);
                    
                    starSwordKnown = true;
                }
                else if (_swap_for == UnknownEnum.Value_12)
                {
                    if (!starSwordKnown)
                    {
                        with (o35_Game)
                            scrSfx(soundSecret, 70, false);
                        
                        muteBGM();
                        o35_Game.stageCount = 120;
                        o35_Game.secret4 = 1;
                        o35_Game.starSwordKnown = true;
                    }
                    
                    scrSaveGame(0);
                }
                
                ds_map_replace(myInventory, "WEAPON", _swap_for);
                _eq[0] = inventorySelect;
            }
            
            break;
        
        case 1:
            _interacted = true;
            
            if (ds_map_find_value(myInventory, "ARMOR") == __inv && _eq[1] == inventorySelect)
            {
                scrDrawTextBoxStringFormat(_x, _box_y, 202, -1, -10, "inventory_popup_wield", _traits[0]);
                gameState = UnknownEnum.Value_4;
            }
            else
            {
                with (o35_Game)
                    scrSfx(soundItemEquip, 50);
                
                scrDrawTextBoxStringFormat(_x, _box_y, 202, -1, -10, "inventory_popup_equip", _traits[0]);
                var _swap = ds_map_find_value(myInventory, "ARMOR");
                var _swap_for = ds_list_find_value(_inv, inventorySelect);
                ds_map_replace(myInventory, "ARMOR", _swap_for);
                _eq[1] = inventorySelect;
                gameState = UnknownEnum.Value_4;
                moved = true;
            }
            
            break;
        
        case 2:
            _interacted = true;
            
            if (ds_map_find_value(myInventory, "SHIELD") == __inv && _eq[2] == inventorySelect)
            {
                scrDrawTextBoxStringFormat(_x, _box_y, 202, -1, -10, "inventory_popup_wield", _traits[0]);
                gameState = UnknownEnum.Value_4;
            }
            else
            {
                with (o35_Game)
                    scrSfx(soundItemEquip, 50);
                
                scrDrawTextBoxStringFormat(_x, _box_y, 202, -1, -10, "inventory_popup_equip", _traits[0]);
                var _swap = ds_map_find_value(myInventory, "SHIELD");
                var _swap_for = ds_list_find_value(_inv, inventorySelect);
                ds_map_replace(myInventory, "SHIELD", _swap_for);
                _eq[2] = inventorySelect;
                gameState = UnknownEnum.Value_4;
                moved = true;
            }
            
            break;
        
        case 4:
            with (o35_Game)
                scrSfx(soundItemHold, 50);
            
            _interacted = true;
            
            if (ds_map_find_value(myInventory, "ACCESSORY") == __inv && _eq[3] == inventorySelect)
            {
                scrDrawTextBoxStringFormat(_x, _box_y, 202, -1, -10, "inventory_popup_unequip", _traits[0]);
                ds_map_replace(myInventory, "ACCESSORY", -1);
                _eq[3] = -1;
                gameState = UnknownEnum.Value_4;
            }
            else
            {
                var _swap = ds_map_find_value(myInventory, "ACCESSORY");
                var _swap_for = ds_list_find_value(_inv, inventorySelect);
                ds_map_replace(myInventory, "ACCESSORY", _swap_for);
                _eq[3] = inventorySelect;
                gameState = UnknownEnum.Value_0;
                moved = true;
            }
            
            break;
    }
    
    ds_map_replace(myInventory, "EQUIPPED_SELECTION", _eq);
    trace("USING ITEM 2", __inv, _traits[1], _eq);
    return _interacted;
}

enum UnknownEnum
{
    Value_0,
    Value_4 = 4,
    Value_12 = 12,
    Value_13
}
