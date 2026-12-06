function scr19_ItemCreate()
{
    var itemID = argument[0];
    ds_grid_set(global.g19_dsItem, itemID, 0, argument[1]);
    ds_grid_set(global.g19_dsItem, itemID, 1, argument[2]);
    ds_grid_set(global.g19_dsItem, itemID, 2, argument[3]);
    ds_grid_set(global.g19_dsItem, itemID, 3, argument[4]);
    ds_grid_set(global.g19_dsItem, itemID, 4, argument[5]);
    ds_grid_set(global.g19_dsItem, itemID, 5, argument[6]);
    ds_grid_set(global.g19_dsItem, itemID, 6, argument[7]);
    ds_grid_set(global.g19_dsItem, itemID, 7, argument[8]);
    
    if (argument_count > 9)
    {
        ds_grid_set(global.g19_dsItem, itemID, 8, argument[9]);
        ds_grid_set(global.g19_dsItem, itemID, 9, argument[10]);
    }
    
    if (argument_count > 11)
    {
        ds_grid_set(global.g19_dsItem, itemID, 10, argument[11]);
        ds_grid_set(global.g19_dsItem, itemID, 11, argument[12]);
    }
}
