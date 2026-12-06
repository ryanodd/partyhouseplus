function scr45_GuinViewShift()
{
    var _donemoving = false;
    
    if (instance_exists(o45__pTop))
    {
        if (moveDir == 180)
        {
            if (camera_get_view_y(view_get_camera(0)) < areaY)
            {
                set_yview(camera_get_view_y(view_get_camera(0)) + 1);
                exit;
            }
            else if ((camera_get_view_y(view_get_camera(0)) + 216) > (areaY + areaHeight))
            {
                set_yview(camera_get_view_y(view_get_camera(0)) - 1);
                exit;
            }
            
            if (o45__pTop.x > (x - 32))
            {
                o45__pTop.x -= 1;
            }
            else
            {
                with (o45__pTop)
                {
                    respawn_x = x;
                    respawn_y = y;
                }
            }
            
            if (camera_get_view_x(view_get_camera(0)) > (x - screenWidth))
                set_xview(camera_get_view_x(view_get_camera(0)) - 4);
            else
                _donemoving = true;
        }
        else if (moveDir == 0)
        {
            if (camera_get_view_y(view_get_camera(0)) < areaY)
            {
                set_yview(camera_get_view_y(view_get_camera(0)) + 1);
                exit;
            }
            else if ((camera_get_view_y(view_get_camera(0)) + 216) > (areaY + areaHeight))
            {
                set_yview(camera_get_view_y(view_get_camera(0)) - 1);
                exit;
            }
            
            if (o45__pTop.x < (x + 32))
            {
                o45__pTop.x += 1;
            }
            else
            {
                with (o45__pTop)
                {
                    respawn_x = x;
                    respawn_y = y;
                }
            }
            
            if (camera_get_view_x(view_get_camera(0)) < x)
                set_xview(camera_get_view_x(view_get_camera(0)) + 4);
            else
                _donemoving = true;
        }
        else if (moveDir == 90)
        {
            if (camera_get_view_x(view_get_camera(0)) < areaX)
            {
                set_xview(round(approach(camera_get_view_x(view_get_camera(0)), areaX, 1)));
                exit;
            }
            else if ((camera_get_view_x(view_get_camera(0)) + 384) > (areaX + areaWidth))
            {
                set_xview(round(approach(camera_get_view_x(view_get_camera(0)), (areaX + areaWidth) - 384, 1)));
                exit;
            }
            
            if (currArea == 19)
            {
                if (o45__pTop.y > (y - 48))
                {
                    o45__pTop.y -= 1;
                }
                else
                {
                    with (o45__pTop)
                    {
                        respawn_x = x;
                        respawn_y = y;
                    }
                }
            }
            else if (o45__pTop.y > (y - 32))
            {
                o45__pTop.y -= 1;
            }
            else
            {
                with (o45__pTop)
                {
                    respawn_x = x;
                    respawn_y = y;
                }
            }
            
            if (camera_get_view_y(view_get_camera(0)) > ((areaY + areaHeight) - screenHeight))
            {
                set_yview(camera_get_view_y(view_get_camera(0)) - 4);
                
                if (camera_get_view_y(view_get_camera(0)) < ((areaY + areaHeight) - screenHeight))
                    set_yview((areaY + areaHeight) - screenHeight);
            }
            else
            {
                _donemoving = true;
            }
        }
        else if (moveDir == 270)
        {
            if (camera_get_view_x(view_get_camera(0)) < areaX)
            {
                set_xview(round(approach(camera_get_view_x(view_get_camera(0)), areaX, 1)));
                exit;
            }
            else if ((camera_get_view_x(view_get_camera(0)) + 384) > (areaX + areaWidth))
            {
                set_xview(round(approach(camera_get_view_x(view_get_camera(0)), (areaX + areaWidth) - 384, 1)));
                exit;
            }
            
            if (o45__pTop.y < (y + 32))
            {
                o45__pTop.y += 1;
            }
            else
            {
                with (o45__pTop)
                {
                    respawn_x = x;
                    respawn_y = y;
                }
            }
            
            if (camera_get_view_y(view_get_camera(0)) < areaY)
            {
                set_yview(camera_get_view_y(view_get_camera(0)) + 4);
                
                if (camera_get_view_y(view_get_camera(0)) > areaY)
                    set_yview(areaY);
            }
            else
            {
                _donemoving = true;
            }
        }
        
        if (_donemoving)
            state = 3;
    }
    
    if (state == 3)
    {
        with (o45__pTop)
        {
            respawn_view_x = camera_get_view_x(view_get_camera(0));
            respawn_view_y = camera_get_view_y(view_get_camera(0));
        }
        
        with (o45__EnemySpot)
            triggered = 0;
        
        scrDeactivateOutsideArea(areaX, areaY, areaWidth, areaHeight);
        instance_deactivate_object(o45_as_BlockShiftHorz);
        instance_deactivate_object(o45_as_BlockShiftVert);
        mp_grid_destroy(pathGrid);
        pathGrid = mp_grid_create(areaX, areaY, areaWidth div 16, areaHeight div 16, 16, 16);
        instance_activate_object(o45_DoorBlue);
        instance_activate_object(o45_DoorRed);
        instance_activate_object(o45_DoorGreen);
        instance_activate_object(o45_WallTopCrack);
        
        with (o45_WallTopCrack)
        {
            if (broken)
                visible = false;
        }
        
        mp_grid_add_instances(pathGrid, obj_floor, false);
        mp_grid_add_instances(pathGrid, o45_WallTopCrack, false);
        spotted = 0;
        
        with (o45__Game)
            scr45_MissionReset(true);
    }
}
