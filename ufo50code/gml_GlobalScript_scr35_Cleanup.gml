function scr35_Cleanup()
{
    with (o35_Game)
    {
        if (ds_exists(lootTable, ds_type_list))
        {
            ds_list_destroy(lootTable);
            lootTable = -1;
        }
        
        var _itemList = ds_map_find_value(myInventory, "ITEM_LIST");
        
        if (ds_exists(_itemList, ds_type_list))
        {
            ds_list_destroy(_itemList);
            ds_map_set(myInventory, "ITEM_LIST", -1);
        }
        
        if (ds_exists(interactList, ds_type_list))
        {
            ds_list_destroy(interactList);
            interactList = -1;
        }
    }
    
    with (o35__Enemy)
    {
        if (ds_exists(attackTraits, ds_type_list))
        {
            ds_list_destroy(attackTraits);
            attackTraits = -1;
        }
    }
    
    with (o35_iCrone)
    {
        if (ds_exists(itemList, ds_type_list))
        {
            ds_list_destroy(itemList);
            itemList = -1;
        }
    }
    
    with (o35_iThrone)
    {
        if (ds_exists(levelList, ds_type_list))
        {
            ds_list_destroy(levelList);
            levelList = -1;
        }
    }
    
    with (o35_Game)
    {
        if (ds_exists(mobGrid, ds_type_grid))
        {
            ds_grid_destroy(mobGrid);
            mobGrid = -1;
        }
    }
    
    with (o35_iPuzzleWall)
    {
        if (ds_exists(puzzleGrid, ds_type_grid))
        {
            ds_grid_destroy(puzzleGrid);
            puzzleGrid = -1;
        }
    }
    
    with (o35_Game)
    {
        if (ds_exists(myInventory, ds_type_map))
        {
            ds_map_destroy(myInventory);
            myInventory = -1;
        }
    }
    
    with (o35_eDoll)
    {
        if (ds_exists(string_offsets, ds_type_map))
        {
            ds_map_destroy(string_offsets);
            string_offsets = -1;
        }
    }
}
