event_inherited();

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
    if (on_ground)
    {
        sprite_index = s45_eRatHit;
        
        if (vspd >= 1)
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
        sprite_index = s45_eRatHit;
    }
    
    exit;
}

if (on_ground)
{
    if (state == 0)
    {
        if (hspd > 0)
            facing = 1;
        else if (hspd < 0)
            facing = -1;
        
        if (place_meeting(x + facing, y, obj_floor))
        {
            hspd *= -1;
            facing = -facing;
            turning = 10;
        }
        
        if (facing == -1)
        {
            if (!place_meeting((x - 32) + hspd, y + 8, obj_floor))
            {
                facing = -facing;
                hspd *= -1;
                turning = 10;
            }
            else
            {
                hspd = facing * 2;
            }
        }
        else if (!place_meeting(x + 32 + hspd, y + 8, obj_floor))
        {
            facing = -facing;
            hspd *= -1;
            turning = 10;
        }
        else
        {
            hspd = facing * 2;
        }
    }
    
    if (turning > 0)
    {
        sprite_index = s45_eRatTurn;
        turning--;
        hspd = 0;
    }
    else
    {
        sprite_index = s45_eRat;
    }
}
else
{
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
}

xscale = facing;
