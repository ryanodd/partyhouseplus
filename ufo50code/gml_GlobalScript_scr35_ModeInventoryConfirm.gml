function scr35_ModeInventoryConfirm()
{
    if (instance_exists(oTextBox))
        return false;
    
    scrGetInput(0);
    var _actionPrev = inventoryAction;
    
    if (pressLeft)
        inventoryAction = 0;
    else if (pressRight)
        inventoryAction = 1;
    
    if (inventoryAction != _actionPrev)
    {
        with (o35_Game)
            scrSfx(soundUIToggle, 20);
    }
    else if (fire2pressed)
    {
        switch (inventoryAction)
        {
            case 0:
                event_user(3);
                inventoryAction = 0;
                scr35_UpdateVision();
                break;
            
            case 1:
                var _give = 0;
                
                with (o35_iRedKnight)
                {
                    if (ox == other.pX && oy == other.pY)
                        _give = 1;
                }
                
                with (o35_iCrone)
                {
                    if (ox == other.pX && oy == other.pY)
                        _give = 2;
                }
                
                if (_give == 1)
                {
                    event_user(6);
                    break;
                }
                else if (_give == 2)
                {
                    event_user(7);
                    break;
                }
                
                var _inv = ds_map_find_value(myInventory, "ITEM_LIST");
                var _eq = ds_map_find_value(myInventory, "EQUIPPED_SELECTION");
                
                if (_eq[0] == inventorySelect || _eq[1] == inventorySelect || _eq[2] == inventorySelect || _eq[3] == inventorySelect)
                {
                    trace(ds_list_size(interactList), interactSelect);
                    scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 88, min(camera_get_view_y(view_get_camera(0)) + 53 + ((inventorySelect + 1) * 10), 166), 216, -1, -10, "inventory_popup_nodrop");
                }
                else
                {
                    with (o35_Game)
                        scrSfx(soundItemDrop, 50);
                    
                    var _dn = 1;
                    
                    if (ds_list_find_value(_inv, o35_Game.inventorySelect) == UnknownEnum.Value_40)
                    {
                        _dn = gemCount;
                        gemCount = 0;
                    }
                    
                    if (ds_list_find_value(_inv, o35_Game.inventorySelect) == UnknownEnum.Value_39)
                    {
                        _dn = keyCount;
                        keyCount = 0;
                    }
                    
                    with (instance_create(0, 0, o35_DroppedItem))
                    {
                        si = 44;
                        ox = o35_Game.pX;
                        oy = o35_Game.pY;
                        itemIs = ds_list_find_value(_inv, o35_Game.inventorySelect);
                        itemTraits = scr35_EquipmentTraits(itemIs);
                        itemName = itemTraits[0];
                        itemCount = _dn;
                        interactName[0] = scrStringFormat(scrString("item_take"), itemName);
                        visible = true;
                        depth = -10;
                    }
                    
                    var _traits = scr35_EquipmentTraits(ds_list_find_value(_inv, inventorySelect));
                    scrDrawTextBoxStringFormat(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "inventory_popup_drop", _traits[0]);
                    ds_list_delete(_inv, inventorySelect);
                    
                    if (_eq[0] >= inventorySelect)
                        _eq[0]--;
                    
                    if (_eq[1] >= inventorySelect)
                        _eq[1]--;
                    
                    if (_eq[2] >= inventorySelect)
                        _eq[2]--;
                    
                    if (_eq[3] >= inventorySelect)
                        _eq[3]--;
                    
                    ds_map_replace(myInventory, "EQUIPPED_SELECTION", _eq);
                    inventoryAction = 0;
                    moved = true;
                    gameState = UnknownEnum.Value_0;
                }
                
                break;
        }
    }
    else if (fire1pressed)
    {
        with (o35_Game)
            scrSfx(soundUISubmenuExit, 20);
        
        gameState = UnknownEnum.Value_4;
    }
}

enum UnknownEnum
{
    Value_0,
    Value_4 = 4,
    Value_39 = 39,
    Value_40
}
