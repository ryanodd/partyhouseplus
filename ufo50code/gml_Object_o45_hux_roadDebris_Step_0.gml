if (!instance_exists(o45__pHux))
    exit;

switch (mode)
{
    case 0:
    case -1:
        if (z == 0)
            hspeed = -8;
        
        if (place_meeting(x, y, o45__pHux) && o45__pHux.z < 8 && o45__Game.hp > 0)
        {
            with (o45__pHux)
                event_user(0);
            
            hp = 1;
            event_user(0);
        }
        else if (place_meeting(x, y, o45_pHuxShot) && x < (camera_get_view_x(view_get_camera(0)) + 253.44) && z == 0)
        {
            hspeed = 2;
            zspeed = 2;
            
            with (instance_place(x, y, o45_pHuxShot))
                instance_destroy();
            
            hp -= 1;
            
            if (hp < 1)
            {
                hp = 1;
                event_user(0);
            }
        }
        else if (place_meeting(x, y, o45__pHux) && o45__pHux.z >= 8 && mode != -1)
        {
            mode = 2;
        }
        
        break;
    
    case 1:
        if (z == 0)
            instance_destroy();
        else if (((current_time div 2) % 10) == 0)
            image_angle -= 90;
        
        break;
    
    case 2:
        if (o45__pHux.z == 0)
        {
            var _scoreGain = 0;
            
            with (o45_hux_roadDebris)
            {
                if (mode == 2)
                {
                    _scoreGain += worth;
                    mode = 3;
                }
            }
            
            scr45_GainScore(3, _scoreGain, o45__pHux.x, o45__pHux.y - 16);
        }
        
        break;
}

z = max(z + zspeed, 0);
zspeed -= 0.3;

if (x < (camera_get_view_x(view_get_camera(0)) - 16))
{
    x = camera_get_view_x(view_get_camera(0)) - 16;
    moveCount--;
    
    if (moveCount <= 0)
        instance_destroy();
}

depth = (camera_get_view_y(view_get_camera(0)) + 216) - y;
