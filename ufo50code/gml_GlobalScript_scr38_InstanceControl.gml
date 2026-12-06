function scr38_InstanceControl(arg0)
{
    var _mode = arg0;
    var OVERWORLD_ACTIVATE = 0;
    var OVERWORLD_DEACTIVATE = 1;
    var CAVE_ACTIVATE_PRIMARY = 2;
    var CAVE_ACTIVATE_SECONDARY = 3;
    var CAVE_DEACTIVATE = 4;
    
    if (!instance_exists(o38_Mas))
        exit;
    
    var _yview = camera_get_view_y(view_get_camera(0));
    
    if (_mode == OVERWORLD_ACTIVATE)
    {
        with (o38_Mas)
            stateBGM = 0;
        
        with (o38__enemyA)
            active = true;
        
        with (o38__obstacleA)
            active = true;
        
        with (o38_SpinnerNode)
            active = true;
        
        with (o38_Spinner)
            visible = true;
        
        with (o38_Trailorb)
            active = true;
        
        with (o38_Veil)
            active = true;
        
        exit;
    }
    
    if (_mode == OVERWORLD_DEACTIVATE)
    {
        muteBGM();
        
        with (o38_Mas)
            stateBGM = 2;
        
        with (o38__enemyA)
            event_user(2);
        
        with (o38__obstacleA)
            active = false;
        
        with (o38__hazard)
        {
            if (deletable)
                instance_destroy();
        }
        
        with (o38_SpinnerNode)
            active = false;
        
        with (o38_Spinner)
            visible = false;
        
        with (o38_Trailorb)
            active = false;
        
        with (o38_Star)
            track = false;
        
        exit;
    }
    
    if (_mode == CAVE_ACTIVATE_PRIMARY)
    {
        with (o38_Mas)
            stateBGM = 0;
        
        with (o38_NPC)
        {
            if (y == o38_Mas.yCave)
                active = true;
        }
        
        with (o38_Veil)
            active = false;
        
        exit;
    }
    
    if (_mode == CAVE_ACTIVATE_SECONDARY)
    {
        with (o38__enemyB)
        {
            if (y >= _yview && y < (_yview + 216))
                active = true;
        }
        
        with (o38__spawnerB)
        {
            if (y >= _yview && y < (_yview + 216))
                active = true;
        }
        
        with (o38__obstacleB)
        {
            if (y >= _yview && y < (_yview + 216))
                active = true;
        }
        
        with (o38_Item)
        {
            if (y >= _yview && y < (_yview + 216))
                active = true;
        }
        
        exit;
    }
    
    if (_mode == CAVE_DEACTIVATE)
    {
        muteBGM();
        
        with (o38_Mas)
            stateBGM = 2;
        
        with (o38__enemyB)
        {
            if (active)
            {
                active = false;
                
                if (deletable)
                    instance_destroy();
            }
        }
        
        with (o38__spawnerB)
            active = false;
        
        with (o38__obstacleB)
            active = false;
        
        with (o38__hazard)
        {
            if (deletable)
                instance_destroy();
        }
        
        with (o38_Item)
        {
            if (active)
                instance_destroy();
        }
        
        exit;
    }
}
