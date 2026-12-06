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

if (on_ground)
{
    if (state == 0)
    {
        if (hspd > 0)
            faceLeft = false;
        else if (hspd < 0)
            faceLeft = true;
        
        if (place_meeting(x + hspd, y, obj_floor))
            hp = -999;
        
        if (faceLeft)
        {
            if (!place_meeting((x - 16) + hspd, y + 8, obj_floor))
                hp = -999;
        }
        else if (!place_meeting(x + 16 + hspd, y + 8, obj_floor))
        {
            hp = -999;
        }
    }
}
else
{
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
}

if (thrownCount > 0)
    thrownCount -= 1;
