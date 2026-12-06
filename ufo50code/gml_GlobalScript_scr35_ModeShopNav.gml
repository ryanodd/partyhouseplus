function scr35_ModeShopNav()
{
    if (instance_exists(oTextBox))
        return false;
    
    scrGetInput(0);
    var _shp = shopWith.itemList;
    var _inventorySelectPrev = inventorySelect;
    
    if (pressUp)
        inventorySelect = max(inventorySelect - 1, 0);
    else if (pressDown)
        inventorySelect = min(inventorySelect + 1, ds_list_size(_shp) - 1);
    
    if (inventorySelect != _inventorySelectPrev)
    {
        with (o35_Game)
            scrSfx(soundUINav, 20);
    }
    
    if (fire2pressed)
    {
        event_user(4);
        
        if (ds_list_size(shopWith.itemList) > 0)
            shopWith.interactName = [scrString("crone_trade_prompt"), scrString("crone_steal_prompt")];
        else
            shopWith.interactName = [scrString("crone_trade_prompt")];
        
        if (stealing && !instance_exists(oTextBox))
        {
            scrSfx(soundEncounter, 80);
            scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "crone_anger_dialog");
            gameState = UnknownEnum.Value_1;
            essenceGained = 150;
            var _playerObj = instance_create(camera_get_view_x(view_get_camera(0)) + 193, camera_get_view_y(view_get_camera(0)) + 216 + 48, o35_Player);
            var _enemyObj = instance_create(camera_get_view_x(view_get_camera(0)) + 192, (camera_get_view_y(view_get_camera(0)) + 216) - 64, o35_eCrone);
            _enemyObj.state = UnknownEnum.Value_m1;
            _enemyObj.inForeground = true;
            _enemyObj.depth = 10;
            
            with (shopWith)
                instance_destroy();
        }
    }
    else if (fire1pressed)
    {
        with (o35_Game)
            scrSfx(soundUISubmenuExit, 20);
        
        gameState = UnknownEnum.Value_3;
    }
    
    return true;
}

enum UnknownEnum
{
    Value_m1 = -1,
    Value_1 = 1,
    Value_3 = 3
}
