event_inherited();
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

if (damaged)
{
    if (state == 0)
        state = 1;
    
    damaged = false;
}

if (on_ground)
{
    if (!instance_exists(o01__Player))
    {
        hspd = 0;
    }
    else if (state == 0)
    {
        hspd = 0;
        
        if (point_distance(x, y, o01__Player.x, o01__Player.y) < 96)
        {
            state = 1;
            
            if (o01__Player.x < x)
                faceLeft = true;
            else if (o01__Player.x > x)
                faceLeft = false;
        }
    }
    else if (state == 1)
    {
        if (point_distance(x, y, o01__Player.x, o01__Player.y) > 128)
        {
            state = 0;
        }
        else if (faceLeft)
        {
            hspd = approach(hspd, -S_MAX_H, accel);
            
            if (place_meeting(x + hspd, y, obj_floor))
                faceLeft = false;
        }
        else
        {
            hspd = approach(hspd, S_MAX_H, accel);
            
            if (place_meeting(x + hspd, y, obj_floor))
                faceLeft = true;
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
}
else
{
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
}

if (hspd != 0)
    sprite_index = s01_RammerWalk;
else
    sprite_index = s01_Rammer;

if (thrownCount > 0)
    thrownCount -= 1;
