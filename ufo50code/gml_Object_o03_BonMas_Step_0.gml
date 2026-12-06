if (state == 0)
{
    if (scrOnScreenEx(0) && instance_exists(oPlayer))
    {
        var sTot = instance_number(o03_eChairEnd);
        
        for (var i = 0; i < sTot; i++)
        {
            var pp = instance_find(o03_eChairEnd, i);
            
            if (pp.x > camera_get_view_x(view_get_camera(0)) && pp.x < (camera_get_view_x(view_get_camera(0)) + 384))
            {
                xSpawn[sNum] = pp.x + 8;
                ySpawn[sNum] = pp.y + 8;
                sNum++;
            }
        }
        
        sNum--;
        spawnList = ds_list_create();
        
        for (var i = 0; i < sNum; i++)
            ds_list_add(spawnList, i);
        
        scrShuffle(spawnList);
        state = 1;
    }
}
else if (state == 1)
{
    for (var i = 0; i < cycle; i++)
    {
        var r = ds_list_find_value(spawnList, i);
        var jewel = instance_create(xSpawn[r], ySpawn[r], o03_Jewel);
        jewel.mSpeed = 0.5 * cycle;
    }
    
    state = 2;
}
else if (state == 2)
{
    var _end = false;
    
    if (instance_number(o03_Jewel) == 0)
    {
        if (cycle < 7)
        {
            t = 0;
            cycle++;
            scrShuffle(spawnList);
            state = 1;
        }
        else
        {
            _end = true;
        }
    }
    else if (t++ >= 600)
    {
        _end = true;
    }
    
    if (t == 480 || t == 510 || t == 540 || t == 570)
    {
        with (o03_Jewel)
            dflash = 4;
    }
    
    if (_end)
    {
        if (ds_exists(spawnList, ds_type_list))
        {
            ds_list_destroy(spawnList);
            spawnList = -1;
        }
        
        with (o03_Jewel)
            instance_destroy();
        
        var _goal = instance_create(x, y, o03_Goal);
        _goal.image_index = 0;
        _goal.image_speed = 0.05;
        instance_destroy();
        exit;
    }
}
