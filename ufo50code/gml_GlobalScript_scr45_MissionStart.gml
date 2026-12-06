function scr45_MissionStart(arg0)
{
    switch (arg0)
    {
        case -1:
            scrBGM(bgm45_modeRescue);
            set_view(1152, 224);
            scrDeactivateOutsideView(0, 0);
            scrActivateRegion(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), 384, 224, true);
            
            with (o45_rescueEntity)
                instance_destroy();
            
            with (o45_rescueController)
                instance_destroy();
            
            with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o45_rescueController))
            {
                var _resc = scrIRandom(3);
                
                switch (other.sel)
                {
                    case 0:
                        _resc = 0;
                        break;
                    
                    case 1:
                        _resc = 6;
                        break;
                    
                    case 2:
                        _resc = 3;
                        break;
                    
                    case 3:
                        _resc = 9;
                        break;
                }
                
                to_rescue = _resc;
                event_user(0);
            }
            
            hpMax = 4;
            hp = hpMax;
            state = 5;
            currWorld = 5;
            substate = 0;
            currArea = 0;
            areaX = 2304;
            areaY = 0;
            areaWidth = screenWidth;
            areaHeight = screenHeight;
            timer = 0;
            
            with (all)
                trace(object_get_name(object_index), x, y);
            
            break;
        
        case 1:
            set_view(0, 0);
            hpMax = 8;
            hp = hpMax;
            state = 1;
            currWorld = 1;
            currLevel = 0;
            substate = 0;
            currArea = 0;
            areaX = 0;
            areaY = 0;
            areaWidth = screenWidth * 6;
            areaHeight = screenHeight;
            scrDeactivateOutsideView(0, 0);
            scrActivateRegion(areaX, areaY, areaWidth, areaHeight, true);
            alarm[0] = 1;
            modeTransition = 504;
            break;
        
        case 11:
            currAreaPrev = currArea;
            areaXPrev = areaX;
            areaYPrev = areaY;
            areaWidthPrev = areaWidth;
            areaHeightPrev = areaHeight;
            set_view(0, 2016);
            hpMax = 8;
            hp = hpMax;
            state = 1;
            currWorld = 1;
            substate = 0;
            currArea = 0;
            areaX = camera_get_view_x(view_get_camera(0));
            areaY = camera_get_view_y(view_get_camera(0));
            areaWidth = screenWidth * 6;
            areaHeight = screenHeight;
            scrDeactivateOutsideView(0, 0);
            scrActivateRegion(areaX, areaY, areaWidth, areaHeight, true);
            alarm[0] = 1;
            break;
        
        case 2:
            hpMax = 4;
            hp = hpMax;
            state = 2;
            currWorld = 2;
            substate = 0;
            currArea = 0;
            areaX = 1920;
            areaY = 672;
            areaWidth = screenWidth + (screenWidth / 2);
            areaHeight = screenHeight;
            timer = 0;
            set_view((1920 + (areaWidth / 2)) - (screenWidth / 2), 672);
            scrDeactivateOutsideView(0, 0);
            scrActivateRegion(areaX, areaY, areaWidth, areaHeight, true);
            alarm[0] = 1;
            break;
        
        case 12:
            currAreaPrev = currArea;
            areaXPrev = areaX;
            areaYPrev = areaY;
            areaWidthPrev = areaWidth;
            areaHeightPrev = areaHeight;
            set_view(1920, 896);
            hpMax = 4;
            hp = hpMax;
            state = 2;
            currWorld = 2;
            substate = 0;
            currArea = 0;
            areaX = camera_get_view_x(view_get_camera(0));
            areaY = camera_get_view_y(view_get_camera(0));
            areaWidth = screenWidth + (screenWidth / 2);
            areaHeight = screenHeight;
            timer = 0;
            scrDeactivateOutsideView(0, 0);
            scrActivateRegion(areaX, areaY, areaWidth, areaHeight, true);
            alarm[0] = 1;
            
            for (var i = 0; i < 9; i++)
                instance_create(1920 + (i * 64), 960, o45_ColdFloor2);
            
            for (var i = 0; i < 9; i++)
                instance_create(1920 + (i * 64), 928, o45_ColdFloor3);
            
            break;
        
        case 3:
            set_view(1536, 2016);
            scrDeactivateOutsideView(0, 0);
            scrActivateRegion(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), 384, 224, true);
            alarm[0] = 1;
            hpMax = 2;
            hp = hpMax;
            state = 3;
            currWorld = 3;
            substate = 0;
            currArea = 0;
            areaX = 1536;
            areaY = 2016;
            areaWidth = screenWidth;
            areaHeight = screenHeight;
            mp_grid_destroy(pathGrid);
            pathGrid = mp_grid_create(areaX, areaY, areaWidth div 16, areaHeight div 16, 16, 16);
            instance_activate_object(o45_WallTopCrack);
            mp_grid_add_instances(pathGrid, obj_floor, false);
            mp_grid_add_instances(pathGrid, o45_WallTopCrack, false);
            
            if (sneakList != -1)
                ds_list_destroy(sneakList);
            
            sneakList = ds_list_create();
            spotted = 0;
            
            if (instance_exists(o45__pTop))
            {
                with (o45__pTop)
                    skipFrameCount = 10;
            }
            
            break;
        
        case 31:
            scrBGM(bgm45_modeStealth);
            state = 3;
            currWorld = 3;
            substate = 0;
            currArea = currAreaPrev;
            areaX = areaXPrev;
            areaY = areaYPrev;
            areaWidth = areaWidthPrev;
            areaHeight = areaHeightPrev;
            set_view(areaX, areaY);
            hpMax = 2;
            hp = hpMax;
            scrDeactivateOutsideView(0, 0);
            scrActivateRegion(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), 384, 224, true);
            scr45_MissionReset(true);
            mp_grid_destroy(pathGrid);
            pathGrid = mp_grid_create(areaX, areaY, areaWidth div 16, areaHeight div 16, 16, 16);
            instance_activate_object(o45_WallTopCrack);
            mp_grid_add_instances(pathGrid, obj_floor, false);
            mp_grid_add_instances(pathGrid, o45_WallTopCrack, false);
            spotted = 0;
            
            if (instance_exists(o45__pTop))
            {
                with (o45__pTop)
                    skipFrameCount = 10;
            }
            
            instance_create(1856, 1280, o45_iCardGreen);
            break;
        
        case 34:
            scrBGM(bgm45_modeStealth);
            state = 3;
            currWorld = 3;
            substate = 0;
            currArea = currAreaPrev;
            areaX = areaXPrev;
            areaY = areaYPrev;
            areaWidth = areaWidthPrev;
            areaHeight = areaHeightPrev;
            set_view(areaX, areaY);
            hpMax = 2;
            hp = hpMax;
            scrDeactivateOutsideView(0, 0);
            scrActivateRegion(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), 384, 224, true);
            scr45_MissionReset(true);
            mp_grid_destroy(pathGrid);
            pathGrid = mp_grid_create(areaX, areaY, areaWidth div 16, areaHeight div 16, 16, 16);
            instance_activate_object(o45_WallTopCrack);
            mp_grid_add_instances(pathGrid, obj_floor, false);
            mp_grid_add_instances(pathGrid, o45_WallTopCrack, false);
            spotted = 0;
            
            if (instance_exists(o45__pTop))
            {
                with (o45__pTop)
                    skipFrameCount = 10;
            }
            
            instance_create(144, 96, o45_iCardBlue);
            break;
        
        case 4:
            set_view(2304, 0);
            scrDeactivateOutsideView(0, 0);
            scrActivateRegion(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), 384, 224, true);
            hpMax = 4;
            hp = hpMax;
            state = 4;
            currWorld = 4;
            substate = 0;
            currArea = 0;
            areaX = 2304;
            areaY = 0;
            areaWidth = screenWidth;
            areaHeight = screenHeight;
            timer = 0;
            alarm[0] = 1;
            break;
        
        case 14:
            currAreaPrev = currArea;
            areaXPrev = areaX;
            areaYPrev = areaY;
            areaWidthPrev = areaWidth;
            areaHeightPrev = areaHeight;
            set_view(1920, 1120);
            scrDeactivateOutsideView(0, 0);
            scrActivateRegion(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), 384, 224, true);
            alarm[0] = 1;
            hpMax = 4;
            hp = hpMax;
            state = 4;
            currWorld = 4;
            substate = 0;
            currArea = 0;
            areaX = camera_get_view_x(view_get_camera(0));
            areaY = camera_get_view_y(view_get_camera(0));
            areaWidth = screenWidth;
            areaHeight = screenHeight;
            timer = 0;
            break;
    }
}
