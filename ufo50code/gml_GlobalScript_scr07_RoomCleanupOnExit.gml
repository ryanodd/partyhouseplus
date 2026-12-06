function scr07_RoomCleanupOnExit()
{
    with (o07__Enemy)
    {
        x = xstart;
        y = ystart;
        hp = maxHP;
    }
    
    with (o07__EnemyMoveable)
    {
        x = xstart;
        y = ystart;
        hp = maxHP;
    }
    
    with (o07__EnemyShot)
        instance_destroy();
    
    with (o07_eHoming)
        instance_destroy();
    
    with (o07_pShadow)
        instance_destroy();
    
    with (o07_pShot)
        instance_destroy();
    
    with (o07_eDropper)
    {
        for (var _i = 0; _i < ds_list_size(spawnList); _i++)
        {
            if (instance_exists(ds_list_find_value(spawnList, _i)))
                instance_destroy(ds_list_find_value(spawnList, _i));
        }
        
        ds_list_clear(spawnList);
    }
}
