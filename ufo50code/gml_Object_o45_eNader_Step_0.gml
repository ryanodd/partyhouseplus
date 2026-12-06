if (instance_exists(oTextBox) || o45__Game.state == -99)
{
    speed = 0;
    hspd = 0;
    exit;
}

with (o45__pAsimov)
{
    if (aes_intro < 100)
        exit;
}

with (o45__Game)
{
    if (modeTransition != 0)
        exit;
}

event_inherited();
reloadCount = min(reloadCount, 160);
var accel, fric;

if (on_ground)
{
    accel = S_RUN_ACCEL;
    fric = S_RUN_FRIC;
}
else
{
    accel = S_AIR_ACCEL;
    fric = S_AIR_FRIC;
}

if (stunned)
{
    sprite_index = s45_eNaderHit;
    image_speed = 0;
    
    if (hp > 0)
    {
        image_index = 0;
        vspd = approach(vspd, S_MAX_V, S_GRAVITY);
    }
    else if (on_ground)
    {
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
        vspd = approach(vspd, S_MAX_V, S_GRAVITY);
    }
    
    exit;
}

if (on_ground)
{
    if (!instance_exists(o45__pAsimov))
    {
        hspd = 0;
    }
    else if (state == -1)
    {
        sprite_index = s45_eNaderWalk;
        moveCount = 50;
        reloadCount = 50;
    }
    else if (state == 0)
    {
        hspd = 0;
        
        if (point_distance(x, y, o45__pAsimov.x, o45__pAsimov.y) < 256)
        {
            if (reloadCount == 0)
            {
                if (sprite_index != s45_eNaderThrow)
                {
                    image_index = 0;
                    sprite_index = s45_eNaderThrow;
                }
                
                image_speed = 0.02;
                
                if ((image_index - image_speed) < 1 && image_index >= 1)
                {
                    var obj = instance_create(x, y - 16, o45_eGrenade);
                    obj.vspeed = clamp(-abs(camera_get_view_y(view_get_camera(0)) - y) * 0.035, -5, -2);
                    
                    if (verify(o45__pAsimov))
                        obj.hspeed = clamp((o45__pAsimov.x - x) * 0.01, -4, 4);
                    else
                        obj.hspeed = xscale * 2;
                    
                    shotsFired += 1;
                    
                    if (shotsFired >= 3)
                    {
                        shotsFired = 0;
                        reloadCount = reloadCountMax * 3;
                    }
                    else
                    {
                        reloadCount = reloadCountMax * 0.5;
                    }
                    
                    moveCount = 50;
                }
            }
            else if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else if (point_distance(x, y, o45__pAsimov.x, o45__pAsimov.y) < 64)
            {
                moveCount = 100;
                state = 4;
            }
            else
            {
                moveCount = 100;
                state = 1;
            }
        }
        else
        {
            reloadCount = reloadCountMax * 0.5;
            moveCount = 0;
        }
    }
    else if (state == 1)
    {
        if (o45__pAsimov.x < (x - 96))
        {
            hspd = approach(hspd, -S_MAX_H, accel);
        }
        else if (o45__pAsimov.x > (x + 96))
        {
            hspd = approach(hspd, S_MAX_H, accel);
        }
        else
        {
            moveCount = 30;
            state = 0;
        }
        
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            moveCount = 30;
            state = 0;
        }
    }
    else if (state == 2)
    {
        hspd = approach(hspd, 0, fric);
        
        if (on_ground)
        {
            state = 3;
            moveCount = 50;
        }
    }
    else if (state == 3)
    {
        hspd = approach(hspd, 0, fric);
        
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            moveCount = 30;
            state = 0;
        }
    }
    else if (state == 4)
    {
        if (x < o45__pAsimov.x)
            hspd = approach(hspd, -S_MAX_H, accel);
        else
            hspd = approach(hspd, S_MAX_H, accel);
        
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            moveCount = 30;
            state = 0;
        }
    }
}
else
{
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
}

if (instance_exists(o45__pAsimov))
{
    if (o45__pAsimov.x < x)
        faceLeft = true;
    else
        faceLeft = false;
}

if (hspd != 0 && !place_meeting(x, y, obj_floor))
{
    sprite_index = s45_eNaderWalk;
    image_speed = 0.2;
}
else if (sprite_index != s45_eNaderThrow)
{
    sprite_index = s45_eNaderStand;
}

if (thrownCount > 0)
    thrownCount -= 1;

if (reloadCount > 0)
    reloadCount -= 1;
