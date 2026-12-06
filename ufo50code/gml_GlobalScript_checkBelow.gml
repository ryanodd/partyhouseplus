function checkBelow()
{
    if (vspd < 0)
        return false;
    
    return place_meeting(x, y + 1, obj_floor) || (place_meeting(x, y + 1, obj_jumpthru) && !place_meeting(x, y, obj_jumpthru));
}
