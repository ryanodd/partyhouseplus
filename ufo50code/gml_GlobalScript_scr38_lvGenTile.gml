function scr38_lvGenTile(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
{
    var xx = arg1 * 16;
    var yy = (arg2 * 16) + arg6;
    var iAdd = min(arg1 + 1, arg7 - 1);
    var iSub = max(0, arg1 - 1);
    var jAdd = min(arg2 + 1, arg8 - 1);
    var jSub = max(0, arg2 - 1);
    
    if (arg5 < 1)
    {
        if (ds_grid_get(arg0, arg1, jSub) == 1)
            scr38_lvGenTileAdd(bg38_UFO_II, arg3, arg4 + 32, 16, 16, xx, yy, 100);
        else if (scrIRandom(20) == 0)
            scr38_lvGenTileAdd(bg38_UFO_II, arg3 + scrChoose(0, 16, 16, 16, 16, 16), arg4 + 16, 16, 16, xx, yy, 100);
        else
            scr38_lvGenTileAdd(bg38_UFO_II, arg3, arg4, 16, 16, xx, yy, 100);
        
        exit;
    }
    
    if (arg5 == 1.5)
    {
        if (scrIRandom(7) == 0 && ds_grid_get(arg0, arg1, jSub) < 10)
        {
            scr38_lvGenTileAdd(bg38_UFO_II, arg3 + (scrChoose(0, 0, 1) * 16), arg4 + 96, 16, 8, xx, yy - 16, 90);
            scr38_lvGenTileAdd(bg38_UFO_II, arg3 + (scrChoose(0, 1, 2, 3) * 16), arg4, 16, 16, xx, yy - 8, 90);
            scr38_lvGenTileAdd(bg38_UFO_II, arg3, arg4 + 104, 16, 8, xx, yy + 8, 90);
        }
        else if (scrIRandom(7) > 0)
        {
            scr38_lvGenTileAdd(bg38_UFO_II, arg3, arg4 + 96, 16, 16, xx, yy, 100);
        }
        else
        {
            scr38_lvGenTileAdd(bg38_UFO_II, arg3 + 16, arg4 + 96, 16, 16, xx, yy, 100);
        }
    }
    
    if (arg5 == 1 || arg5 == 2)
    {
        var valjAdd = ds_grid_get(arg0, arg1, jAdd);
        var valjSub = ds_grid_get(arg0, arg1, jSub);
        
        if (scrIRandom(4) == 0)
        {
            var valiAdd = ds_grid_get(arg0, iAdd, arg2);
            var valiSub = ds_grid_get(arg0, iSub, arg2);
            
            if (scrIRandom(5) == 0)
            {
                if (valiAdd <= 1 && !arg9[iAdd][arg2])
                {
                    scr38_lvGenTileAdd(bg38_UFO_II, arg3 + 32, arg4 + 64, 32, 16, xx, yy, 95);
                    arg9[arg1][arg2] = true;
                    arg9[iAdd][arg2] = true;
                    exit;
                }
                
                if (valiSub <= 1 && !arg9[iSub][arg2])
                {
                    scr38_lvGenTileAdd(bg38_UFO_II, arg3 + 32, arg4 + 64, 32, 16, xx - 16, yy, 95);
                    arg9[arg1][arg2] = true;
                    arg9[iSub][arg2] = true;
                    exit;
                }
            }
            
            if (scrIRandom(2) == 0 && valjAdd <= 1 && !arg9[arg1][jAdd])
            {
                if (!(arg3 == 192 && arg4 == 128))
                {
                    scr38_lvGenTileAdd(bg38_UFO_II, arg3 + 32, arg4 + 80, 16, 32, xx, yy, 95);
                }
                else
                {
                    var atile = instance_create(xx, yy, o38_aTile);
                    atile.sprite_index = s38_atTube;
                    atile.image_speed = 0.05;
                }
                
                arg9[arg1][arg2] = true;
                arg9[arg1][jAdd] = true;
                exit;
            }
            
            var valAddAdd = ds_grid_get(arg0, iAdd, jAdd);
            
            if (valiAdd <= 1 && !arg9[iAdd][arg2] && valjAdd <= 1 && !arg9[arg1][jAdd] && valAddAdd <= 1 && !arg9[iAdd][jAdd])
            {
                if (!(arg3 == 64 && arg4 == 128))
                {
                    scr38_lvGenTileAdd(bg38_UFO_II, arg3, arg4 + 64, 32, 32, xx, yy, 95);
                }
                else
                {
                    var atile = instance_create(xx, yy, o38_aTile);
                    atile.sprite_index = s38_atBrain;
                    atile.image_speed = 0.025;
                }
                
                arg9[arg1][arg2] = true;
                arg9[iAdd][arg2] = true;
                arg9[arg1][jAdd] = true;
                arg9[iAdd][jAdd] = true;
                exit;
            }
        }
        
        if (scrIRandom(10) == 0)
        {
            var tRand = scrIRandom(4);
            
            if (tRand < 2)
                scr38_lvGenTileAdd(bg38_UFO_II, arg3 + 16, arg4, 16, 16, xx, yy, 100);
            else if (tRand < 4)
                scr38_lvGenTileAdd(bg38_UFO_II, arg3 + 32, arg4, 16, 16, xx, yy, 100);
            else
                scr38_lvGenTileAdd(bg38_UFO_II, arg3 + 48, arg4, 16, 16, xx, yy, 100);
            
            exit;
        }
        else
        {
            if ((valjSub == 11 || valjSub == 20) && valjAdd == 0)
                scr38_lvGenTileAdd(bg38_UFO_II, arg3, arg4 + 48, 16, 16, xx, yy, 100);
            else
                scr38_lvGenTileAdd(bg38_UFO_II, arg3, arg4, 16, 16, xx, yy, 100);
            
            exit;
        }
    }
    
    if (arg5 == 5)
    {
        if (ds_grid_get(arg0, iSub, arg2) == 10)
        {
            scr38_lvGenTileAdd(bg38_UFO_II, arg3 + 16, arg4 + 32, 16, 16, xx, yy, 100);
            var k = jAdd;
            
            while (ds_grid_get(arg0, arg1, k) == 10)
            {
                scr38_lvGenTileAdd(bg38_UFO_II, arg3 + 16, arg4 + 48, 16, 16, xx, (k * 16) + arg6, 100);
                k++;
                
                if ((k * 16) >= 192)
                    exit;
            }
        }
        else if (ds_grid_get(arg0, iAdd, arg2) == 10)
        {
            scr38_lvGenTileAdd(bg38_UFO_II, arg3 + 32, arg4 + 16, 16, 16, xx, yy, 100);
            var k = jAdd;
            
            while (ds_grid_get(arg0, arg1, k) == 10)
            {
                scr38_lvGenTileAdd(bg38_UFO_II, arg3 + 32, arg4 + 32, 16, 16, xx, (k * 16) + arg6, 100);
                k++;
                
                if ((k * 16) >= 192)
                    exit;
            }
        }
        else if (scrIRandom(15) != 0)
        {
            scr38_lvGenTileAdd(bg38_UFO_II, arg3 + 32, arg4 + 48, 16, 16, xx, yy, 100);
        }
        else
        {
            scr38_lvGenTileAdd(bg38_UFO_II, arg3 + 48, arg4 + 48, 16, 16, xx, yy, 100);
        }
        
        arg9[arg1][arg2] = true;
        exit;
    }
    
    if (arg5 == 20 || arg5 == 22)
    {
        if (scrIRandom(20) != 0)
        {
            scr38_lvGenTileAdd(bg38_UFO_II, arg3 + 48, arg4 + 16, 16, 16, xx, yy, 100);
        }
        else
        {
            var atile = instance_create(xx, yy, o38_aTile);
            atile.sprite_index = aTil[floor(global.g38_level * 0.5)];
            atile.image_speed = 0.2;
        }
        
        exit;
    }
    
    if (arg5 == 21 || arg5 == 23)
    {
        if (scrIRandom(20) != 0)
        {
            scr38_lvGenTileAdd(bg38_UFO_II, arg3 + 48, arg4 + 32, 16, 16, xx, yy, 100);
        }
        else
        {
            var atile = instance_create(xx, yy, o38_aTile);
            atile.sprite_index = aTil[floor(global.g38_level * 0.5) + 10];
            atile.image_speed = 0.2;
        }
        
        exit;
    }
    
    if (arg5 == 3)
    {
        scr38_lvGenTileAdd(bg38_UFO_II, arg3 + 32, arg4 + 16, 16, 16, xx, yy, 100);
        arg9[arg1][arg2] = true;
        exit;
    }
    
    if (arg5 == 3.5)
    {
        scr38_lvGenTileAdd(bg38_UFO_II, arg3 + 32, arg4 + 32, 16, 16, xx, yy, 100);
        arg9[arg1][arg2] = true;
        exit;
    }
    
    if (arg5 == 30)
    {
        scr38_lvGenTileAdd(bg38_UFO_II, arg3 + 32, arg4 + 48, 16, 16, xx, yy, 100);
        arg9[arg1][arg2] = true;
        exit;
    }
    
    if (arg5 == 25)
    {
        scr38_lvGenTileAdd(bg38_UFO_II, 48, 32, 16, 16, xx, yy, 100);
        exit;
    }
    
    if (arg5 == 11 || arg5 == 17 || arg5 == 18)
    {
        if (scrIRandom(7) == 0)
        {
            scr38_lvGenTileAdd(bg38_UFO_II, arg3 + scrChoose(0, 16, 32, 48), arg4 + 112, 16, 16, xx, yy, 100);
            exit;
        }
    }
    
    if (arg5 == 50)
    {
        scr38_lvGenTileAdd(bg38_UFO_II, arg3 + 48, arg4 + 96, 16, 16, xx, yy, 100);
        arg9[arg1][arg2] = true;
        exit;
    }
}
