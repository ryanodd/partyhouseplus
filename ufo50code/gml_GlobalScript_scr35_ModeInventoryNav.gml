function scr35_ModeInventoryNav()
{
    if (instance_exists(oTextBox))
        return false;
    
    scrGetInput(0);
    var _inv = ds_map_find_value(myInventory, "ITEM_LIST");
    
    if (pressUp)
    {
        with (o35_Game)
            scrSfx(soundUINav, 20);
        
        if (inventorySelect > 0)
            inventorySelect = max(inventorySelect - 1, 0);
        else
            inventorySelect = ds_list_size(_inv) - 1;
    }
    else if (pressDown)
    {
        with (o35_Game)
            scrSfx(soundUINav, 20);
        
        inventorySelect = (inventorySelect + 1) % ds_list_size(_inv);
    }
    else if (fire2pressed)
    {
        with (o35_Game)
            scrSfx(soundUISubmenuEnter, 20);
        
        inventoryAction = 0;
        gameState = UnknownEnum.Value_7;
    }
    else if (fire1pressed)
    {
        with (o35_Game)
            scrSfx(soundUISubmenuExit, 20);
        
        gameState = UnknownEnum.Value_3;
    }
}

enum UnknownEnum
{
    Value_3 = 3,
    Value_7 = 7
}
