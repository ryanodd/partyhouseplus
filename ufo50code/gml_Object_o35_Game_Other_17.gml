var _inv = ds_map_find_value(myInventory, "ITEM_LIST");
var _eq = ds_map_find_value(myInventory, "EQUIPPED_SELECTION");

if (_eq[0] == inventorySelect || _eq[1] == inventorySelect || _eq[2] == inventorySelect || _eq[3] == inventorySelect)
{
    scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 88, min(camera_get_view_y(view_get_camera(0)) + 53 + ((inventorySelect + 1) * 10), 166), 216, -1, -10, "inventory_popup_nodrop");
}
else
{
    var _given = ds_list_find_value(_inv, o35_Game.inventorySelect);
    
    if (_given == UnknownEnum.Value_39 || _given == UnknownEnum.Value_40 || _given == UnknownEnum.Value_54 || _given == UnknownEnum.Value_55 || _given == UnknownEnum.Value_56 || _given == UnknownEnum.Value_49)
    {
        scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "crone_sell_dialog_refuse");
        gameState = UnknownEnum.Value_0;
        moved = true;
        inventoryAction = 0;
    }
    else
    {
        if ((scr35_ItemCost(_given) + isHonorable) < 4)
        {
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "crone_sell_dialog_cheap");
        }
        else
        {
            var _traits = scr35_EquipmentTraits(_given);
            var _value = max(ceil((scr35_ItemCost(_given) - 3) * 0.75) + isHonorable, 1);
            ds_list_delete(_inv, inventorySelect);
            scr35_PlayerHasItem(UnknownEnum.Value_40, 1, _value);
            var _str1 = scrStringFormatExt("crone_sell_dialog", 26, 3, _traits[0], _value);
            scrDrawTextBoxEx(global.g35_tx, global.g35_ty, 240, scrDrawTextBoxGetHeight(_str1, 32, 16, 3), -10, _str1[0], _str1[1], _str1[2]);
            
            if (_eq[0] >= inventorySelect)
                _eq[0]--;
            
            if (_eq[1] >= inventorySelect)
                _eq[1]--;
            
            if (_eq[2] >= inventorySelect)
                _eq[2]--;
            
            if (_eq[3] >= inventorySelect)
                _eq[3]--;
            
            ds_map_replace(myInventory, "EQUIPPED_SELECTION", _eq);
        }
        
        moved = true;
        gameState = UnknownEnum.Value_0;
        inventoryAction = 0;
    }
}

enum UnknownEnum
{
    Value_0,
    Value_39 = 39,
    Value_40,
    Value_49 = 49,
    Value_54 = 54,
    Value_55,
    Value_56
}
