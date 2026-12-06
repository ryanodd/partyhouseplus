if ((in_cutscene == 8 || in_cutscene == 0) && other.image_index == 3 && on_ground && !crouching)
{
    if (o45__Game.modeTransition == 0)
    {
        image_blend = c_white;
        y = other.y + 40;
        vspd = 0;
        
        if ((round(x div 2) * 2) != (other.x + 24))
        {
            sprite_index = s45_pAsimovWalk;
            image_speed = 0.2;
            
            if ((other.x + 24) != x)
                faceLeft = (other.x + 24) < x;
            
            hspd = sign((other.x + 24) - x);
        }
        else
        {
            sprite_index = s45_pAsimovStand;
            hspd = 0;
            faceLeft = false;
            o45__Game.modeTransition = -384;
        }
    }
    else if (o45__Game.modeTransition == -16)
    {
        o45__Game.modeTransition = 384;
        
        if (o45__Game.currLevel == 1)
        {
            x = 960;
            y = 384;
            respawn_x = x;
            respawn_y = y;
        }
        else
        {
            x = 64;
            y = 392;
            respawn_x = x;
            respawn_y = y;
        }
        
        in_cutscene = 0;
        set_view((x div o45__Game.screenWidth) * o45__Game.screenWidth, (y - 216) + 96);
        
        with (o45__Game)
        {
            if (o45__Game.currLevel == 1)
            {
                areaX = 768;
                areaY = 224;
            }
            else
            {
                areaX = 0;
                areaY = 224;
            }
            
            areaWidth = screenWidth;
            areaHeight = screenHeight;
            instance_activate_object(o45_as_ElevatorDoor);
            
            with (o45_as_ElevatorDoor)
            {
                x = xstart;
                y = ystart;
            }
            
            scrDeactivateOutsideView(0, 0);
            scrActivateRegion(areaX, areaY, areaWidth, areaHeight, true);
            
            with (o45_as_ElevatorRoom)
                instance_destroy();
            
            currLevel += 1;
        }
    }
}
