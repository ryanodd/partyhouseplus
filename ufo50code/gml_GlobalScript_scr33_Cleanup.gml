function scr33_Cleanup()
{
    with (o33_Game)
    {
        if (ds_exists(unitPool[1], ds_type_list))
        {
            ds_list_destroy(unitPool[1]);
            unitPool[1] = -1;
        }
        
        if (ds_exists(unitPool[2], ds_type_list))
        {
            ds_list_destroy(unitPool[2]);
            unitPool[2] = -1;
        }
        
        if (ds_exists(reservePool[1], ds_type_list))
        {
            ds_list_destroy(reservePool[1]);
            reservePool[1] = -1;
        }
        
        if (ds_exists(reservePool[2], ds_type_list))
        {
            ds_list_destroy(reservePool[2]);
            reservePool[2] = -1;
        }
        
        if (ds_exists(battleList[1], ds_type_list))
        {
            ds_list_destroy(battleList[1]);
            battleList[1] = -1;
        }
        
        if (ds_exists(battleList[2], ds_type_list))
        {
            ds_list_destroy(battleList[2]);
            battleList[2] = -1;
        }
        
        if (ds_exists(atomPool, ds_type_list))
        {
            ds_list_destroy(atomPool);
            atomPool = -1;
        }
    }
    
    with (o33_Game)
        instance_destroy();
    
    with (o33_UnitClass)
        instance_destroy();
    
    with (o33_Camera)
        instance_destroy();
    
    with (o33_TestProjectile)
        instance_destroy();
    
    with (o33_FogDrawer)
        instance_destroy();
}
