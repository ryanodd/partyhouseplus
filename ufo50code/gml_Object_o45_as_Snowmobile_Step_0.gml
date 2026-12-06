if (instance_exists(oTextBox) || o45__Game.state == -99)
{
    speed = 0;
    hspd = 0;
    vspd = 0;
    exit;
}

event_inherited();
miscCount++;

if (on_ground)
{
    var accel = S_RUN_ACCEL;
    var fric = S_RUN_FRIC;
}
else
{
    var accel = S_AIR_ACCEL;
    var fric = S_AIR_FRIC;
}

if (stunned)
{
    image_speed = 0;
    
    if (hp > 0)
    {
        image_index = 0;
        vspd = approach(vspd, S_MAX_V, S_GRAVITY);
    }
    else if (on_ground)
    {
        sprite_index = s45_as_eSnowmobileHurt;
        image_index = min(image_index + 1, 2);
        
        if (vspd >= 1 && image_index < 2)
        {
            on_ground = false;
            vspd = -vspd * 0.8;
            hspd = hspd / 2;
        }
        else
        {
            vspd = 0;
            hspd = approach(hspd, 0, 0.5);
            
            if (!dead)
            {
                dead = true;
                blink = 999;
                alarm[10] = 120;
                alarm[11] = 1;
            }
        }
    }
    else
    {
        sprite_index = s45_as_eSnowmobileHurt;
        vspd = approach(vspd, S_MAX_V, S_GRAVITY);
    }
    
    exit;
}
else
{
    image_speed = 0.2;
}

if (on_ground)
{
    if (hspd == 0)
    {
        if (o45__pAsimov.x > (x - 128 - 48))
            hspd = -0.1;
    }
    else
    {
        if (faceLeft)
            hspd = min(-1, max(hspd - S_RUN_ACCEL, -S_MAX_H));
        else
            hspd = max(1, min(hspd + S_RUN_ACCEL, S_MAX_H));
        
        if (x < (camera_get_view_x(view_get_camera(0)) - 256))
        {
            faceLeft = false;
            hspd = S_MAX_H;
            x = camera_get_view_x(view_get_camera(0)) - 64;
            
            repeat (80)
            {
                if (place_meeting(x, y, obj_floor))
                    y--;
                else
                    break;
            }
        }
        else if (x > (camera_get_view_x(view_get_camera(0)) + 384 + 256))
        {
            faceLeft = true;
            hspd = -S_MAX_H;
            x = camera_get_view_x(view_get_camera(0)) + 384 + 64;
            
            repeat (80)
            {
                if (place_meeting(x, y, obj_floor))
                    y--;
                else
                    break;
            }
        }
    }
    
    do_jump = true;
}
else if (do_jump)
{
    vspd = S_JUMP_SPEED;
    do_jump = false;
}
else
{
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
}

if (faceLeft)
    xscale = -1;
else
    xscale = 1;
