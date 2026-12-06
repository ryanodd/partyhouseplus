if (puzzleType == 0)
{
    if (!puzzleSolved)
    {
        scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "env_puzzle_wall_desc");
        o35_Game.puzzleCurrent = id;
        o35_Game.gameState = UnknownEnum.Value_10;
        used = true;
    }
    else if (puzzleSolved == 1)
    {
        var _inv = ds_map_find_value(o35_Game.myInventory, "ITEM_LIST");
        
        if (ds_list_size(_inv) < o35_Game.maxInventory || scr35_PlayerHasItem(UnknownEnum.Value_40))
            o35_Game.puzzleCurrent = id;
        else
            scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "inventory_full");
        
        used = true;
    }
    else if (puzzleSolved == 2)
    {
        scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "env_puzzle_wall_done");
        used = true;
    }
}
else if (puzzleType == 1)
{
}
else if (puzzleType == 2)
{
    var _inv = ds_map_find_value(o35_Game.myInventory, "ITEM_LIST");
    
    if (ds_list_size(_inv) < o35_Game.maxInventory)
    {
        with (o35_Game)
            scrSfx(soundItemPickup, 50);
        
        switch (puzzleId)
        {
            case 0:
                scr35_PlayerHasItem(UnknownEnum.Value_54, 1, 1);
                scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "item_ruby_obtain");
                break;
            
            case 1:
                scr35_PlayerHasItem(UnknownEnum.Value_55, 1, 1);
                scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "item_emerald_obtain");
                break;
            
            case 2:
                scr35_PlayerHasItem(UnknownEnum.Value_56, 1, 1);
                scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "item_sapphire_obtain");
                break;
        }
        
        puzzleSolved = true;
        puzzleId = -1;
        interactName = -1;
    }
    else
    {
        scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "inventory_full");
    }
    
    used = true;
}

enum UnknownEnum
{
    Value_10 = 10,
    Value_40 = 40,
    Value_54 = 54,
    Value_55,
    Value_56
}
