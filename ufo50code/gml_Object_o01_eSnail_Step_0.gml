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
        var tx = -1;
        
        if (hspd > 0)
            tx = 1;
        
        if (place_meeting(x + tx, y, obj_floor))
            hspd *= -1;
        
        if (!place_meeting(x + (16 * tx), y + 16, obj_floor))
        {
            faceLeft = !faceLeft;
            hspd *= -1;
        }
        
        if (hspd > 0)
            faceLeft = false;
        else if (hspd < 0)
            faceLeft = true;
    }
}
else
{
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
}

if (thrownCount > 0)
    thrownCount -= 1;
