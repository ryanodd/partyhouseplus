if (o45__Game.modeTransition == 0)
{
    o45__Game.modeTransition = -384;
}
else if (o45__Game.modeTransition == -16)
{
    in_cutscene = false;
    o45__Game.modeTransition = 384;
    
    switch (room)
    {
        case rm45_CyberOwls:
            x = 32;
            y = 1272;
            in_cutscene = 5;
            
            with (o45__Game)
            {
                areaX = 0;
                areaY = 448;
                areaWidth = screenWidth * 2;
                areaHeight = screenHeight * 4;
            }
            
            break;
        
        case rm45_CyberOwls2:
            switch (o45__Game.currLevel)
            {
                case 0:
                    x = 2416;
                    y = 1152;
                    in_cutscene = 10;
                    
                    with (o45__Game)
                    {
                        areaX = 2304;
                        areaY = 1120;
                        areaWidth = screenWidth;
                        areaHeight = screenHeight * 5;
                    }
                    
                    break;
                
                case 1:
                    x = 32;
                    y = 1944;
                    
                    with (o45__Game)
                    {
                        areaX = 0;
                        areaY = 1792;
                        areaWidth = screenWidth * 3;
                        areaHeight = screenHeight;
                    }
                    
                    break;
                
                case 2:
                    x = 1168;
                    y = 1944;
                    
                    with (o45__Game)
                    {
                        areaX = 1152;
                        areaY = 1568;
                        areaWidth = screenWidth * 3;
                        areaHeight = screenHeight * 2;
                    }
                    
                    break;
                
                case 3:
                    x = 1984;
                    y = 1512;
                    
                    with (o45__Game)
                    {
                        areaX = 1920;
                        areaY = 1344;
                        areaWidth = screenWidth;
                        areaHeight = screenHeight;
                    }
                    
                    break;
            }
            
            break;
    }
    
    set_view(clamp(0, o45__Game.areaX, o45__Game.areaX + o45__Game.areaWidth), clamp((y - 216) + 96, o45__Game.areaY, o45__Game.areaY + o45__Game.areaHeight));
    respawn_x = x;
    respawn_y = y;
    
    with (o45__Game)
    {
        scrDeactivateOutsideView(0, 0);
        scrActivateRegion(areaX, areaY, areaWidth, areaHeight, true);
        instance_deactivate_object(o45_mapAsimoff);
        alarm[0] = 1;
        camTrack = 0;
        view_Ymax = camera_get_view_y(view_get_camera(0));
    }
    
    o45__Game.currLevel += 1;
}
