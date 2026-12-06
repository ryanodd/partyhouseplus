event_inherited();

if (state == 0)
{
    if (hspeed > 0)
        faceLeft = false;
    else if (hspeed < 0)
        faceLeft = true;
    
    if (place_meeting(x + hspeed, y, obj_floor) || place_meeting(x + hspeed, y, obj_jumpthru))
        hspeed *= -1;
}
