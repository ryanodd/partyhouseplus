function scr45_MissionReset(arg0 = false)
{
    var _ignorelist = ds_list_create();
    
    with (o45__EnemyShot)
    {
        if (object_index != o45_eFireBlock && object_index != o45_eFireBlockDrop)
            instance_destroy();
    }
    
    if (currWorld != 1)
    {
        instance_deactivate_object(o45_as_BlockShiftHorz);
        instance_deactivate_object(o45_as_BlockShiftVert);
        instance_deactivate_object(o45_BreakCrate);
    }
    else
    {
        with (o45_as_BlockShiftHorz)
        {
            x = xstart;
            y = ystart;
            alarm[1] = 1;
            
            if (x < other.areaX || x > (other.areaX + other.areaWidth) || y <= other.areaY || y > (other.areaY + other.areaHeight))
                instance_deactivate_object(id);
        }
        
        with (o45_as_BlockShiftVert)
        {
            x = xstart;
            y = ystart;
            alarm[1] = 1;
            
            if (x < other.areaX || x > (other.areaX + other.areaWidth) || y <= other.areaY || y > (other.areaY + other.areaHeight))
                instance_deactivate_object(id);
        }
    }
    
    if (currWorld == 3 && !arg0)
    {
        instance_activate_object(o45_DoorBlue);
        instance_activate_object(o45_DoorRed);
        instance_activate_object(o45_DoorGreen);
        instance_activate_object(o45_WallTopCrack);
        instance_activate_object(o45_eHackoon);
        
        with (o45_DoorBlue)
        {
            opened = false;
            visible = true;
        }
        
        with (o45_DoorRed)
        {
            opened = false;
            visible = true;
        }
        
        with (o45_DoorGreen)
        {
            opened = false;
            visible = true;
        }
        
        with (o45_WallTopCrack)
        {
            broken = false;
            
            if (room == rm45_CyberOwls2)
                image_index = 1;
            else
                image_index = 0;
            
            image_speed = 0;
        }
        
        with (o45_eHackoon)
            instance_destroy();
    }
    
    with (o45_entityRespawn)
    {
        if ((spawnObj == o45_iCardBlue && other.cardBlue) || (spawnObj == o45_iCardRed && other.cardRed) || (spawnObj == o45_iCardGreen && other.cardGreen))
        {
            continue;
        }
        else if (spawnFully == false || spawnObj == o45_eHawk)
        {
            if (instance_exists(spawnFrom))
                ds_list_add(_ignorelist, spawnFrom);
        }
        else
        {
            event_user(0);
        }
    }
    
    with (o45__EnemyMoveable)
    {
        var _oi = object_index;
        myRespawn = instance_create(x, y, o45_entityRespawn);
        
        with (myRespawn)
        {
            spawnObj = _oi;
            spawnFrom = other.id;
        }
    }
    
    with (o45_LevelMarker)
    {
        var _oi = object_index;
        myRespawn = instance_create(x, y, o45_entityRespawn);
        
        with (myRespawn)
        {
            spawnObj = _oi;
            spawnFrom = other.id;
        }
    }
    
    with (o45_aForklift)
    {
        var _oi = object_index;
        myRespawn = instance_create(x, y, o45_entityRespawn);
        
        with (myRespawn)
        {
            spawnObj = _oi;
            spawnFrom = other.id;
        }
    }
    
    with (o45_aDumpsterBody)
    {
        var _oi = object_index;
        myRespawn = instance_create(x, y, o45_entityRespawn);
        
        with (myRespawn)
        {
            spawnObj = _oi;
            spawnFrom = other.id;
        }
    }
    
    with (o45_as_ElevatorDoor)
    {
        var _oi = object_index;
        myRespawn = instance_create(x, y, o45_entityRespawn);
        
        with (myRespawn)
        {
            spawnObj = _oi;
            spawnFrom = other.id;
        }
    }
    
    with (o45_as_WreckingBall)
    {
        var _oi = object_index;
        myRespawn = instance_create(x, y, o45_entityRespawn);
        
        with (myRespawn)
        {
            spawnObj = _oi;
            spawnFrom = other.id;
        }
    }
    
    with (o45_eFireBlock)
    {
        var _oi = object_index;
        myRespawn = instance_create(x, y, o45_entityRespawn);
        
        with (myRespawn)
        {
            spawnObj = _oi;
            spawnFrom = other.id;
        }
    }
    
    with (o45_eFireBlockDrop)
    {
        var _oi = object_index;
        myRespawn = instance_create(x, y, o45_entityRespawn);
        
        with (myRespawn)
        {
            spawnObj = _oi;
            spawnFrom = other.id;
        }
    }
    
    with (o45_as_BlockShiftHorz)
    {
        var _oi = object_index;
        myRespawn = instance_create(xstart, ystart, o45_entityRespawn);
        
        with (myRespawn)
        {
            spawnObj = _oi;
            spawnFrom = other.id;
            image_xscale = other.image_xscale;
            image_yscale = other.image_yscale;
            image_angle = other.image_angle;
        }
    }
    
    with (o45_as_BlockShiftVert)
    {
        var _oi = object_index;
        myRespawn = instance_create(xstart, ystart, o45_entityRespawn);
        
        with (myRespawn)
        {
            spawnObj = _oi;
            spawnFrom = other.id;
            image_xscale = other.image_xscale;
            image_yscale = other.image_yscale;
            image_angle = other.image_angle;
        }
    }
    
    with (o45_BreakCrate)
    {
        var _oi = object_index;
        myRespawn = instance_create(x, y, o45_entityRespawn);
        
        with (myRespawn)
        {
            spawnObj = _oi;
            spawnFrom = other.id;
        }
    }
    
    with (o45_aBarrel)
    {
        var _oi = object_index;
        myRespawn = instance_create(x, y, o45_entityRespawn);
        
        with (myRespawn)
        {
            spawnObj = _oi;
            spawnFrom = other.id;
        }
    }
    
    with (o45_aCat)
    {
        var _oi = object_index;
        myRespawn = instance_create(x, y, o45_entityRespawn);
        
        with (myRespawn)
        {
            spawnObj = _oi;
            spawnFrom = other.id;
        }
    }
    
    with (o45__EnemyGeneric)
    {
        var _oi = object_index;
        myRespawn = instance_create(x, y, o45_entityRespawn);
        
        with (myRespawn)
        {
            spawnObj = _oi;
            spawnFrom = other.id;
        }
    }
    
    with (o45__EnemyTop)
    {
        if (ds_list_find_index(_ignorelist, id) == -1)
        {
            var _oi = object_index;
            myRespawn = instance_create(x, y, o45_entityRespawn);
            
            with (myRespawn)
            {
                spawnObj = _oi;
                spawnFrom = other.id;
            }
        }
        
        visible = true;
    }
    
    with (o45__ItemTop)
    {
        if (ds_list_find_index(_ignorelist, id) == -1)
        {
            var _oi = object_index;
            myRespawn = instance_create(x, y, o45_entityRespawn);
            
            with (myRespawn)
            {
                spawnObj = _oi;
                spawnFrom = other.id;
                spawnFully = false;
            }
        }
    }
    
    with (o45_eCamSpotTop)
    {
        if (ds_list_find_index(_ignorelist, id) == -1)
        {
            var _oi = object_index;
            triggered = false;
            myRespawn = instance_create(x, y, o45_entityRespawn);
            
            with (myRespawn)
            {
                spawnObj = _oi;
                spawnFrom = other.id;
                spawnFully = false;
            }
        }
    }
    
    with (o45_eSpotlight)
    {
        if (ds_list_find_index(_ignorelist, id) == -1)
        {
            var _oi = object_index;
            triggered = false;
            myRespawn = instance_create(x, y, o45_entityRespawn);
            
            with (myRespawn)
            {
                spawnObj = _oi;
                spawnFrom = other.id;
                spawnFully = false;
            }
        }
    }
    
    ds_list_destroy(_ignorelist);
}
