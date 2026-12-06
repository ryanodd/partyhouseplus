function scr45_Cleanup()
{
    with (o45__Game)
    {
        if (pathGrid != -1)
            mp_grid_destroy(pathGrid);
        
        if (sneakList != -1)
            ds_list_destroy(sneakList);
        
        instance_destroy();
    }
    
    with (o45_rescueController)
    {
        ds_grid_destroy(MAP);
        ds_list_destroy(spawn_list);
    }
    
    global.gv45_stage = 0;
    scrSaveGame(0);
}
