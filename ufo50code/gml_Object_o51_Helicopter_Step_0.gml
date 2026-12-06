if (triggered && !instance_exists(oTextBox))
{
    if (saveState[0] == 0)
    {
        with (o51_Game)
            scrSfx(soundOpen, 50);
        
        saveState[0] = 1;
        image_index = 2;
        triggered = false;
        
        with (o51_Game)
            waiting = false;
    }
    else if (saveState[0] == 1)
    {
        saveState[0] = 2;
        triggered = false;
        
        with (o51_Game)
            waiting = false;
    }
    else if (saveState[0] == 2)
    {
        if (state == 0)
        {
            with (o51_Player)
                visible = false;
            
            image_index = 0;
            state = 1;
            
            with (o51_Game)
                hideHUD = true;
        }
        else if (state == 1)
        {
            if (camera_get_view_y(view_get_camera(0)) > 800)
                set_yview(camera_get_view_y(view_get_camera(0)) - 1);
            
            if (stateCounter == 0)
            {
                with (o51_Game)
                    scrSfxLoop(soundHelicopterFly, 50);
            }
            
            if (stateCounter++ >= 240)
            {
                stateCounter = 0;
                state = 2;
            }
        }
        else if (state == 2)
        {
            if (camera_get_view_y(view_get_camera(0)) > 608)
                set_yview(camera_get_view_y(view_get_camera(0)) - 1);
            else
                state = 3;
        }
        else if (state == 3)
        {
            if (stateCounter++ >= 100)
            {
                state = 4;
                stateCounter = 0;
            }
        }
        else if (state == 4)
        {
            if (y > 200)
            {
                y--;
            }
            else
            {
                var _heli = instance_create((camera_get_view_x(view_get_camera(0)) + 192) - 24, camera_get_view_y(view_get_camera(0)) - 32, o51_HelicopterSmall);
                
                with (_heli)
                    propellorSpeed = other.propellorSpeed;
                
                state = 5;
                
                with (o51_Game)
                    mute(soundHelicopterFly);
            }
        }
        else if (state == 5)
        {
            with (o51_HelicopterSmall)
            {
                if (y < (camera_get_view_y(view_get_camera(0)) + 88))
                    y++;
                else
                    other.state = 6;
            }
        }
        else if (state == 6)
        {
            if (stateCounter++ >= 120)
            {
                stateCounter = 0;
                state = 7;
            }
        }
        else if (state == 7)
        {
            if (stateCounter++ >= 12)
            {
                with (o51_HelicopterSmall)
                {
                    animFrame++;
                    other.stateCounter = 0;
                    
                    if (animFrame == 9)
                        other.state = 8;
                }
            }
        }
        else if (state == 8)
        {
            if (stateCounter++ >= 120)
            {
                instance_create(0, 0, o51_EndingCredit);
                stateCounter = 0;
                state = 9;
            }
        }
        
        if (counter++ >= propellorSpeed)
        {
            counter = 0;
            propellorSpeed = max(propellorSpeed - 2, 3);
            image_index = !image_index;
        }
    }
}
