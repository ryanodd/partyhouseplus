function scr35_ModeInteract()
{
    if (instance_exists(o35_Player) || instance_exists(oTextBox))
        return false;
    
    scrGetInput(0);
    
    if (pressUp)
    {
        with (o35_Game)
            scrSfx(soundUINav, 20);
        
        if (interactSelect > 0)
            interactSelect = max(interactSelect - 1, 0);
        else
            interactSelect = ds_list_size(interactList) - 1;
    }
    else if (pressDown)
    {
        with (o35_Game)
            scrSfx(soundUINav, 20);
        
        interactSelect = (interactSelect + 1) % ds_list_size(interactList);
    }
    else if (fire2pressed)
    {
        var _interacted = false;
        
        if (instance_exists(ds_list_find_value(interactList, interactSelect)) && ds_list_find_value(interactList, interactSelect) > 0)
        {
            with (ds_list_find_value(interactList, interactSelect))
            {
                event_user(0);
                
                if (used)
                    _interacted = true;
                
                used = false;
            }
            
            if (gameState == UnknownEnum.Value_3)
                gameState = UnknownEnum.Value_0;
            
            if (gameState != UnknownEnum.Value_10)
                moved = true;
        }
        else if (ds_list_find_value(interactList, interactSelect) <= 0)
        {
            switch (ds_list_find_value(interactList, interactSelect))
            {
                case -1:
                    with (o35_Game)
                        scrSfx(soundUISubmenuExit, 20);
                    
                    _interacted = true;
                    scr35_TurnTick();
                    turnTickCount = max(10, turnTickCount + 10);
                    
                    if (turnTickCount > 10)
                        turnTickCount = 10 + (turnTickCount % 10);
                    
                    if (gameState != UnknownEnum.Value_1)
                    {
                        waitCount = waitDelay + 1;
                        gameState = UnknownEnum.Value_0;
                        
                        with (o35_iSetpiece)
                        {
                            if (ox == other.pX && oy == other.pY)
                            {
                                other.pX -= lengthdir_x(1, other.pDir);
                                other.pY -= lengthdir_y(1, other.pDir);
                            }
                            
                            visible = false;
                        }
                    }
                    
                    break;
                
                case -2:
                    with (o35_Game)
                        scrSfx(soundUISubmenuEnter, 20);
                    
                    var _inv = ds_map_find_value(myInventory, "ITEM_LIST");
                    
                    if (ds_list_size(_inv) > 0)
                    {
                        _interacted = true;
                        inventorySelect = 0;
                        gameState = UnknownEnum.Value_4;
                    }
                    else
                    {
                        gameState = UnknownEnum.Value_0;
                    }
                    
                    break;
            }
        }
        
        if (!_interacted)
            scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "interaction_nothing");
        
        scr35_UpdateVision();
    }
    else if (fire1pressed)
    {
        with (o35_Game)
            scrSfx(soundUISubmenuExit, 20);
        
        var _canBack = true;
        
        with (o35_iSetpiece)
        {
            if (ox == other.pX && oy == other.pY)
                _canBack = false;
        }
        
        if (_canBack)
        {
            gameState = UnknownEnum.Value_0;
            outOfMenu = true;
        }
    }
    
    return true;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_3 = 3,
    Value_4,
    Value_10 = 10
}
