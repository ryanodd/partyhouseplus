event_inherited();

if (state == -99)
{
    sprite_index = s45_eToad;
    direction = 180;
    speed = 2;
    exit;
}
else if (state == 0)
{
    sprite_index = s45_eToad;
    
    if (x > (camera_get_view_x(view_get_camera(0)) + 288))
    {
        direction = 180;
        speed = 1;
    }
    else
    {
        if (intro)
        {
            with (o45__pHux)
            {
                hux_intro = 0;
                hux_dialog = 1;
            }
            
            intro = false;
        }
        else
        {
            with (o45__pHux)
            {
                if (hux_intro < 150)
                {
                    other.vspeed = 0;
                    exit;
                }
            }
        }
        
        speed = 0;
        
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            state = 2;
            moveCount = 120;
            alarm[0] = 360;
        }
    }
}
else if (state == 1)
{
    sprite_index = s45_eToad;
    speed = approach(speed, 0, 0.2);
    x = approach(x, camera_get_view_x(view_get_camera(0)) + 288, 1);
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else if (hp > (hpMax * 0.33) || scrChoose(true, false))
    {
        state = 2;
        moveCount = 120;
    }
    else
    {
        with (o45__Game)
            scrSfx(soundRoadtoadDash, 60, false, false);
        
        state = 4;
        moveCount = 60;
    }
}
else if (state == 2)
{
    sprite_index = s45_eToadSwing;
    
    if (o45__pHux.y < (y - 16))
        vspeed = approach(vspeed, -1, 0.1);
    else if (o45__pHux.y > (y + 16))
        vspeed = approach(vspeed, 1, 0.1);
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        with (o45__Game)
            scrSfx(soundRoadtoadChain, 60, false, false);
        
        state = 3;
        moveCount = 120;
        
        with (instance_create(x - 40, y - 4, o45_eToadChain))
        {
            depth = other.depth;
            
            if (other.hp < 600)
            {
                state = 4;
                hspeed = -8;
            }
        }
    }
}
else if (state == 3)
{
    sprite_index = s45_eToadThrow;
    speed = 0;
    
    if (!instance_exists(o45_eToadChain))
    {
        state = 1;
        moveCount = 120;
    }
}
else if (state == 4)
{
    sprite_index = s45_eToadThrow;
    vspeed = 0;
    hspeed = approach(hspeed, 5, 0.5);
    
    if (x > (camera_get_view_x(view_get_camera(0)) + 384 + 32))
    {
        x = camera_get_view_x(view_get_camera(0)) - 32;
        y = o45__pHux.y;
    }
    else if (x > (camera_get_view_x(view_get_camera(0)) + 288) && moveCount-- <= 0)
    {
        state = 1;
        moveCount = 120;
    }
}

y = clamp(y, camera_get_view_y(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)) + 216);

with (instance_place(x, y, o45_eBullet))
    instance_destroy();
