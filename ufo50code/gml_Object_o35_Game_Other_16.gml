var _inv = ds_map_find_value(myInventory, "ITEM_LIST");
var _eq = ds_map_find_value(myInventory, "EQUIPPED_SELECTION");

if (_eq[0] == inventorySelect || _eq[1] == inventorySelect || _eq[2] == inventorySelect || _eq[3] == inventorySelect)
{
    scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 88, min(camera_get_view_y(view_get_camera(0)) + 53 + ((inventorySelect + 1) * 10), 166), 216, -1, -10, "inventory_popup_nodrop");
}
else
{
    var _given = ds_list_find_value(_inv, o35_Game.inventorySelect);
    var _rkf = redKnightFavor;
    
    if (_given == UnknownEnum.Value_39 || _given == UnknownEnum.Value_40 || _given == UnknownEnum.Value_54 || _given == UnknownEnum.Value_55 || _given == UnknownEnum.Value_56 || _given == UnknownEnum.Value_49 || _given == UnknownEnum.Value_12 || _given == UnknownEnum.Value_13)
    {
        scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "redknight_nothanks_dialog");
        gameState = UnknownEnum.Value_0;
        moved = true;
        inventoryAction = 0;
    }
    else if (_given == UnknownEnum.Value_11)
    {
        redKnightFavor = min(redKnightFavor + scr35_ItemCost(ds_list_find_value(_inv, o35_Game.inventorySelect)) + (isHonorable * 2), (floor(_rkf / 10) * 10) + 10);
        ds_list_delete(_inv, inventorySelect);
        
        if (redKnightAngered != 0)
            redKnightAngered = -1;
        
        var _str1 = scrStringFormatExt("redknight_gift_zwei_1", 26, 3);
        var _str2 = scrStringFormatExt("redknight_gift_zwei_2", 26, 3);
        var _str3 = undefined;
        
        if (!redCoinReceived)
        {
            _str3 = scrStringFormatExt("redknight_gift_dialog_2b", 26, 3, scrString("item_redcoin"));
            scrDrawTextBoxEx(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, max(scrDrawTextBoxGetHeight(_str1, 32, 16, 3), scrDrawTextBoxGetHeight(_str2, 32, 16, 3), scrDrawTextBoxGetHeight(_str3, 32, 16, 3)), -10, _str1[0], _str1[1], _str1[2], _str2[0], _str2[1], _str2[2], _str3[0], _str3[1], _str3[2]);
        }
        else
        {
            scrDrawTextBoxEx(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, max(scrDrawTextBoxGetHeight(_str1, 32, 16, 3), scrDrawTextBoxGetHeight(_str2, 32, 16, 3)), -10, _str1[0], _str1[1], _str1[2]);
        }
        
        if (_eq[0] >= inventorySelect)
            _eq[0]--;
        
        if (_eq[1] >= inventorySelect)
            _eq[1]--;
        
        if (_eq[2] >= inventorySelect)
            _eq[2]--;
        
        if (_eq[3] >= inventorySelect)
            _eq[3]--;
        
        ds_map_replace(myInventory, "EQUIPPED_SELECTION", _eq);
        
        if (!redCoinReceived)
            scr35_PlayerHasItem(UnknownEnum.Value_49, 1, 1);
        
        gameState = UnknownEnum.Value_0;
        moved = true;
        inventoryAction = 0;
    }
    else
    {
        redKnightFavor = min(redKnightFavor + scr35_ItemCost(ds_list_find_value(_inv, o35_Game.inventorySelect) + (isHonorable * 2)), (floor(_rkf / 10) * 10) + 10);
        ds_list_delete(_inv, inventorySelect);
        
        if (redKnightAngered != 0)
            redKnightAngered = -1;
        
        if ((redKnightFavor % 10) <= (_rkf % 10))
        {
            var _gift = scrChoose(UnknownEnum.Value_40, UnknownEnum.Value_37, UnknownEnum.Value_35, UnknownEnum.Value_36, UnknownEnum.Value_33, UnknownEnum.Value_34);
            
            if ((_rkf % 40) < 20 && (_rkf % 40) >= 10 && hpMax < 80)
                _gift = -2;
            else if ((_rkf % 40) < 40 && (_rkf % 40) >= 30 && maxInventory < 12)
                _gift = -1;
            
            var _traits = scr35_EquipmentTraits(_gift);
            var _str1 = scrStringFormatExt("redknight_gift_dialog_1", 26, 3, _traits[0]);
            var _str2 = "";
            
            if (_gift == UnknownEnum.Value_40)
            {
                scr35_PlayerHasItem(UnknownEnum.Value_40, 1, 5 + (redKnightFavor % 10));
                _str2 = scrStringFormatExt("redknight_gift_dialog_2a", 26, 3, scrStringFormat(scrString("item_gem_plural"), 5 + (redKnightFavor % 10)));
            }
            else if (_gift >= 0)
            {
                scr35_PlayerHasItem(_gift, 1, 1);
                _str2 = scrStringFormatExt("redknight_gift_dialog_2b", 26, 3, _traits[0]);
            }
            else if (_gift == -1)
            {
                _str2 = scrStringFormatExt("redknight_gift_dialog_2c", 26, 3);
                maxInventory = min(maxInventory + 1, 12);
            }
            else if (_gift == -2)
            {
                _str2 = scrStringFormatExt("redknight_gift_dialog_2d", 26, 3);
                hpMax = min(hpMax + 10, 80);
            }
            
            scrDrawTextBoxEx(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, max(scrDrawTextBoxGetHeight(_str1, 32, 16, 3), scrDrawTextBoxGetHeight(_str2, 32, 16, 3)), -10, _str1[0], _str1[1], _str1[2], _str2[0], _str2[1], _str2[2]);
        }
        else
        {
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "redknight_thanks_dialog");
        }
        
        if (_eq[0] >= inventorySelect)
            _eq[0]--;
        
        if (_eq[1] >= inventorySelect)
            _eq[1]--;
        
        if (_eq[2] >= inventorySelect)
            _eq[2]--;
        
        if (_eq[3] >= inventorySelect)
            _eq[3]--;
        
        ds_map_replace(myInventory, "EQUIPPED_SELECTION", _eq);
        gameState = UnknownEnum.Value_0;
        moved = true;
        inventoryAction = 0;
    }
}

enum UnknownEnum
{
    Value_0,
    Value_11 = 11,
    Value_12,
    Value_13,
    Value_33 = 33,
    Value_34,
    Value_35,
    Value_36,
    Value_37,
    Value_39 = 39,
    Value_40,
    Value_49 = 49,
    Value_54 = 54,
    Value_55,
    Value_56
}
